From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing users.extraUsers.<user>.openssh.authorizedKeys.keys does not remove /etc/ssh/authorized_keys.d/<user>
Date: Mon, 21 Mar 2016 01:34:03 +0000
Message-ID: <2559.c199080075@nixpkgs.nixlore.dev>
In-Reply-To: <2559@nixpkgs.nixlore.dev>
References: <2559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2559#issuecomment-199080075
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an [upstream report to allow `StrictModes` within `Match`](https://bugzilla.mindrot.org/show_bug.cgi?id=2498), once this is implemented we can generate the `sshd_config` like this:

``` nix
''
  ... some sshd options ...

  ${map (user: ''
  Match User ${user.name}
    StrictModes no
    AuthorizedKeysFile ${pkgs.writeText "authorized-keys-${user.name}" ''
      ${concatStringsSep "\n" user.openssh.authorizedKeys.keys}
      ${concatMapStringsSep "\n" readFile user.openssh.authorizedKeys.keyFiles}
    ''}
  '') usersWithKeys}

  ... other sshd options ...
''
```

This would be way less racy than adding a "authorized keys file cleaner".

I also thought about patching OpenSSH to prevent mode checking on store paths, but this would actually lead to roughly the same as setting `StrictModes` to `no` because an attacker who is able to modify the `authorized_keys` file in the user's home directory can simply create a file in the Nix store and symlink to it, whereas with `StrictModes` it's assured that the file is only writable by the corresponding user so an attacker can't do the "symlink to the Nix store" trick to bypass that.

Selectively turning off `StrictModes` for only a limited set of `authorized_keys` allows us to still have that check on for user home directories while not checking the modes when we explicitly state the allowed keys by creating a store path along with the main `sshd_config`.
