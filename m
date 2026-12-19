From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: create subvols automatically
Date: Sat, 19 Dec 2026 14:53:55 +0000
Message-ID: <368449.c7869162677@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-7869162677
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219145355.Jw-dC6P8w3pyTXZrtH4mXobQFWa70V01Fm5SHLCO40Y@z>

Good catch @Mynacol!

The owner of `.snapshots` must indeed be root (plus `.spanshots` "must not be writable by anybody else").

From http://snapper.io/manpages/snapper.html#permissions:

> Non-root users can be allowed to use a configuration by setting ALLOW_USERS or ALLOW_GROUPS in the config file. For all operations to work, the user must also be able to read and access the .snapshots directory inside the subvolume. The .snapshots directory must be owned by root and must not be writable by anybody else.
>
> Here are some methods how to achieve that:
>
> * Make the directory accessible for everyone:  
>  `chmod a+rx .snapshots`
> * Make the directory accessible for a group the user belongs to, e.g.:  
>   `chown :users .snapshots`
> * Make the directory accessible for the user using ACLs, e.g.:  
>   `setfacl -m u:tux:rx .snapshots`

Instead of adding a "don't create `.snapshots`" switch, it would also be fine if the default configuration was applied only if the `.snapshots` doesn't exists: people who want to customize it could just create the `.snapshots` subvolume beforehand.

IIUC that would rule out `systemd-tmpfiles`, since it resets ownership/permissions (but it seems it would be out anyway because it requires `/` to be btrfs?).

Maybe the whole thing could be handled with a one-shot service `wantedBy` `snapper-timeline.service`?

Something like:

```nix
systemd.services.snapper-setup = {
  description = "Create .snapshot directories for snapper";
  requiredBy = [ "snapper-timeline.service" ]; # or wantedBy, if snpper-timeline should run even if this fails
  before = [ "snapper-timeline.service" ];
  script = ''
  umask 077 # if we want .snapshots to have mode 700   
  # for each subvolume
  [[ ! -e $subvolume/.snapshots ]] || btrfs subvolume create $subvolume/.snapshots
  '';
  serviceConfig.Type = "oneshot";
};
```

(with a more robust script logic, of course)

People who want to create some `.snapshots` dir on their own should just

```nix
systemd.services.snapper-setup.preStart = ''
umask 022 # to get mode 755
[[ ! -e some/path/.snapshots ]] || btrfs subvolume create some/path/.snapshots
chmod a+rx some/path/.snapshots
'';
```

It would be nice to have a command for creating subvolumes that is more ergonomic than `btrfs subvolume create` (think, something like `mkdir -p` or `install -d`).
