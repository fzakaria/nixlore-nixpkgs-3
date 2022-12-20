From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Tue, 20 Dec 2022 22:22:43 +0000
Message-ID: <31260.c1360394683@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-1360394683
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a stupid-but-simple workaround: if the mount unit changed, preemptively stop it in an activation script. This makes NixOS start the unit instead of attempting and failing to reload it.

Here's an example for VMware guest's `run-vmblock\\x2dfuse.mount` unit. Adjust the `name` variable as needed if you're using this for a different unit:

```
system.activationScripts.vmware-mount-reload-workaround = {
  deps = [ "etc" ];
  text = ''
    name=run-vmblock\\x2dfuse.mount
    path=etc/systemd/system/$name
    old_mount=/run/current-system/$path
    new_mount=$systemConfig/$path

    if ! ${pkgs.diffutils}/bin/diff "$old_mount" "$new_mount" >/dev/null 2>&1; then
      ${pkgs.systemd}/bin/systemctl stop "$name"
    fi
  '';
};
```
