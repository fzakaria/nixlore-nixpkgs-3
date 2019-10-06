From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scylladb don't compile on nixos
Date: Sun, 06 Oct 2019 11:48:57 +0000
Message-ID: <70049.c538739370@nixpkgs.nixlore.dev>
In-Reply-To: <70049@nixpkgs.nixlore.dev>
References: <70049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70049#issuecomment-538739370
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [larluo@nixos-larluo:~]$ nix-env -f '<nixpkgs-unstable>' -iA scylladb
> installing 'scylladb-3.0.5'
> these derivations will be built:
>   /nix/store/lp8phrjp1g1fmmh1cfp8jrz7q3a7f505-scylladb-3.0.5.drv
> building '/nix/store/lp8phrjp1g1fmmh1cfp8jrz7q3a7f505-scylladb-3.0.5.drv'...
> unpacking sources
> unpacking source archive /nix/store/2nr9978qp56qnmrl4phm1d8p9l4dhkp3-scylla-403f66e
> source root is scylla-403f66e
> patching sources
> applying patch /nix/store/4s4hblyppc69qjk8133ahx9p4xsf9s0z-seastar-configure-script-paths.patch
> patching file seastar/configure.py
> patching script interpreter paths in ./configure.py
> ./configure.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/bin/python3"
> configuring
> Traceback (most recent call last):
>   File "./configure.py", line 38, in <module>
>     for line in open('/etc/os-release'):
> FileNotFoundError: [Errno 2] No such file or directory: '/etc/os-release'
> builder for '/nix/store/lp8phrjp1g1fmmh1cfp8jrz7q3a7f505-scylladb-3.0.5.drv' failed with exit code 1
> error: build of '/nix/store/lp8phrjp1g1fmmh1cfp8jrz7q3a7f505-scylladb-3.0.5.drv' failed
> 
> [larluo@nixos-larluo:~]$ cat /etc/os-release
> NAME=NixOS
> ID=nixos
> VERSION="19.09pre177248.ed1b59a98e7 (Loris)"
> VERSION_CODENAME=loris
> VERSION_ID="19.09pre177248.ed1b59a98e7"
> PRETTY_NAME="NixOS 19.09pre177248.ed1b59a98e7 (Loris)"
> LOGO="nix-snowflake"
> HOME_URL="https://nixos.org/"
> SUPPORT_URL="https://nixos.org/nixos/support.html"
> BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
> ```
@clojurians-org Able to replicate on NixOS, but only with `sandbox = true`

That is, a build against current `nixpkgs` master with `nix-build -A scylladb --option sandbox false` succeeds for me on NixOS 18.09

Will work on fixing that, but in the meantime you have a workaround.
