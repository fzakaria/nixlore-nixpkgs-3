From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hammer - new package
Date: Tue, 28 Oct 2014 10:22:52 +0000
Message-ID: <4694.c60734832@nixpkgs.nixlore.dev>
In-Reply-To: <4694@nixpkgs.nixlore.dev>
References: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694#issuecomment-60734832
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the below in hammer's `default.nix`:

```
        extraCmds = ''
              export PKG_CONFIG_PATH=\$PKG_CONFIG_PATH:\$i/lib/pkgconfig
           '';
```

This did not work. How would I make scons remember the `$PKG_CONFIG_PATH`?

Just for clarity sake this is the process I'm following (please correct me if I'm going wrong):

```
[stewart@rivergod:/tmp/nix-shell-hammer]$ nix-shell /home/stewart/nixdev/nixpkgs -A hammer

[nix-shell:/tmp/nix-shell-hammer]$ cd hammer-1.0.0-rc3/

[nix-shell:/tmp/nix-shell-hammer/hammer-1.0.0-rc3]$ configurePhase 
no configure script, doing nothing

[nix-shell:/tmp/nix-shell-hammer/hammer-1.0.0-rc3]$ buildPhase 
make flags: SHELL=/nix/store/j9z585f73bl8i5r0q9pvzwanc7xh5fns-bash-4.2-p51/bin/bash    
common.mk:2: *** This is the old build system. Use "scons" to build, or use make REALLY_USE_OBSOLETE_BUILD_SYSTEM=yes.  Stop.

```

etc as per https://nixos.org/wiki/Create_and_debug_nix_packages
