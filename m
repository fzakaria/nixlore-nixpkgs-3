From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Thu, 12 Oct 2017 14:52:58 +0000
Message-ID: <30332.c336162185@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-336162185
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install in a nix-shell:
```
ciil@eridani:~/vcs/nixpkgs % nix-shell --version
nix-shell (Nix) 1.11.15
ciil@eridani:~/vcs/nixpkgs % nixos-version
18.03.git.c9b5c3b (Impala)
ciil@eridani:~/vcs/nixpkgs % nix-shell -p "texlive.combine { inherit (texlive) scheme-full; }"
error: stack overflow (possible infinite recursion)
ciil@eridani:~/vcs/nixpkgs % nix-shell -p texlive.combined.scheme-full
error: stack overflow (possible infinite recursion)
```
With `texlive.combined.scheme-full` in `environment.systemPackages` in my configuration.nix:
```
ciil@eridani:~/vcs/nixpkgs % sudo nixos-rebuild switch
[sudo] password for ciil: 
building Nix...
building the system configuration...
error: stack overflow (possible infinite recursion)
```

Without the texlive package my system evaluates. Some more information:
```
ciil@eridani:~/vcs/nixpkgs % git log  --pretty=oneline | head -n 4
f9c41823dfcee731cf507c1cf249c0f79667fa91 (HEAD -> texlive2017) texlive: 2016 -> 2017
05ab1e0e48896063810cf6658847a9e6a5a4c454 Merge pull request #30065 from 4z3/brscan4
8bc5f04c06044ba6e7a328d5ee654c6fade41293 brscan4: 0.4.4-2 -> 0.4.4-4
b465d9c1fff4e92d6790e10dafc6a578c44ac98e Merge pull request #29460 from sifmelcara/add/rime
ciil@eridani:~/vcs/nixpkgs % nix-shell -p texlive.combined.scheme-full --verbose
evaluating file ‘/nix/store/jvx8pvvh4ycn7n5zispwwsqg1184cf3k-nix-1.11.15/share/nix/corepkgs/derivation.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/default.nix’
|   evaluating file ‘/home/ciil/vcs/nixpkgs/lib/minver.nix’
|   evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/impure.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/booter.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/lists.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/trivial.nix’
evaluating file ‘/home/ciil/.config/nixpkgs/config.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/systems/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/attrsets.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/systems/inspect.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/linux/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/stage.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/fixed-points.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/adapters.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/build-support/trivial-builders.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/splice.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/all-packages.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/top-level/aliases.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/generic/default.nix’
|   evaluating file ‘/home/ciil/vcs/nixpkgs/lib/customisation.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/systems/parse.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/types.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/strings.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/text/gawk/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/servers/x11/xorg/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/stdenv/generic/check-meta.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/systems/platforms.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/typesetting/tex/texlive/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/typesetting/tex/texlive/pkgs.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/lib/meta.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/typesetting/tex/texlive/combine.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/build-support/buildenv/default.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/typesetting/tex/texlive/bin.nix’
evaluating file ‘/home/ciil/vcs/nixpkgs/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix’
error: stack overflow (possible infinite recursion)
```
My `/home/ciil/.config/nixpkgs/config.nix` allows broken and unfree packages, nothing else.
