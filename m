From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Sun, 17 Feb 2019 23:07:28 +0000
Message-ID: <55938.c464523634@nixpkgs.nixlore.dev>
In-Reply-To: <55938@nixpkgs.nixlore.dev>
References: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938#issuecomment-464523634
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I'm hitting two roadblocks with bolt itself:

1. Building the man pages fails somewhere inside asciidoc:

```
[21/94] Generating boltctl-man with a custom command.
FAILED: boltctl.1
/nix/store/nh2pywspgv2m7sn9c8nhjb59rs31x0pm-asciidoc-8.6.9/bin/a2x -d manpage -f manpage -D . -a 'manmanual=bolt Manual' -a mansource=bolt -a revnumber=0.7 ../docs/boltctl.1.txt
a2x: WARNING: --destination-dir option is only applicable to HTML based outputs
a2x: ERROR: "xmllint" --nonet --noout --valid "/build/source/build/boltctl.1.xml" returned non-zero exit status 4
```

I'm not sure how to get more information / further work on that.

2. If I disable manpage generation (`mesonFlags = [ "-Dman=false" ]`), everything compiles and links just fine but then fails with:

```
[91/92] Linking target test-udev.
[92/92] Linking target test-sysfs.
glibPreInstallPhase
glibPreInstallPhase
installing
install flags: install
[0/1] Installing files.
pkexec must be setuid root
FAILED: meson-install
/nix/store/y6jq0jwxhzjackxp6bsyh93v9s6bnpa6-meson-0.49.0/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
builder for '/nix/store/clxfzrq236dw0sqc6imvn0lqmpbyzcfb-bolt-0.7.drv' failed with exit code 1
error: build of '/nix/store/clxfzrq236dw0sqc6imvn0lqmpbyzcfb-bolt-0.7.drv' failed
```
