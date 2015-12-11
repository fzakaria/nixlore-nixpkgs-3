From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build util-linux with systemd support.
Date: Fri, 11 Dec 2015 16:02:24 +0000
Message-ID: <11637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11637
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a question the a bug, but it would be nice to find the best solution.

Some util-linux programs have extra features that are available when compiled with systemd support. For example `logger --journald` can be used to add structured data into the journal from the shell.

The hard part is that in nixos systemd depends on util-linux which creates a dependency cycle so it isn't as simple as adding `systemd pkgconfig` to the requirements.

Below I have included a workaround that creates a new package with systemd support, however this isn't particularly nice because it means that you have to have two versions of util-linux.

``` nix
{
    nixpkgs.config.packageOverrides = pkgs: rec {
        utillinux-sd = pkgs.stdenv.lib.overrideDerivation pkgs.utillinux (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.systemd pkgs.pkgconfig ];
            configureFlags = old.configureFlags + ''
                --with-systemd
                --with-systemdsystemunitdir=$out/lib/systemd/system/
            '';
        });
    };
}
```

The `--with-systemd` flag isn't required but it is nice because it causes a failure if systemd isn't found.

`--with-systemdsystemunitdir` is required otherwise it tries to write it's unit file into the systemd store directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11637
