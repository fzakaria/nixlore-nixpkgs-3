From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: 2.6.8 -> 2.6.9
Date: Thu, 13 Jul 2017 08:50:33 +0000
Message-ID: <27278.rc127161692@nixpkgs.nixlore.dev>
In-Reply-To: <27278.patch.a3aa0ba18be4@nixpkgs.nixlore.dev>
References: <27278@nixpkgs.nixlore.dev> <27278.patch.a3aa0ba18be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27278#discussion_r127161692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -100,48 +57,50 @@ stdenv.mkDerivation rec {
> [...]
> +         "--enable-smp"
> +         "--enable-large-ramfile"
> +         "--enable-repeat-speedups"
> +         "--enable-handlers-chaining"
> +         "--enable-trace-linking"
> +         "--enable-configurable-msrs"
> +         "--enable-show-ips"
> +         "--enable-debugger"

I get:

```
checking for repeated IO and mem copy speedups... yes
checking for gcc / MSVC nmake fast function calls optimization... no
checking for handlers chaining speedups... yes
checking for trace linking speedups support... yes
checking support for configurable MSR registers... yes
checking show IPS... yes
checking for use of .cpp as suffix... no
checking for Bochs internal debugger support... yes
checking for flex... not_found
checking for yacc... not_found
checking whether to generate parser / lexer files... no
checking for disassembler support... yes
checking enable Bochs internal debugger GUI... yes
checking for gdb stub enable... yes
configure: error: --enable-debugger and --enable-gdb-stub are mutually exclusive
builder for ‘/nix/store/155nqasd6hwck25maxdwl6dikc2i1cq9-bochs-2.6.9.drv’ failed with exit code 1
error: build of ‘/nix/store/155nqasd6hwck25maxdwl6dikc2i1cq9-bochs-2.6.9.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
The invocation of "nix-shell -p bochs" failed
$ git worktree prune
python3 review.py 27278  46.89s user 4.41s system 51% cpu 1:39.71 total
```
