From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Tue, 01 Mar 2016 20:34:31 +0000
Message-ID: <13602.c190889824@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-190889824
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>    HASKELL INFRASTRUCTURE
>    H: peti
>    F: pkgs/top-level/haskell-packages.nix
>    F: pkgs/development/compilers/ghc/*
>    F: pkgs/development/haskell-modules/lib.nix
> ```
> 
>  where "H:" is a GitHub user name and "F:" are filename-matching regexps to help identify whether a particular change affects this subsystem (not required).

Do I understand correctly, that H: line can also be repeated?

> - Add meta.maintainers fields to NixOS modules.
> - Document the policy (e.g. changes need approval from the responsible maintainers).
> - Make a little tool that given a diff tells you who the responsible maintainers are. It would do this by 1) matching the modified files in the diff against the "F:" regexps in the MAINTAINERS file; and 2) looking for a meta.maintainers field in the modified files. Also make a GitHub bot that applies this tool to incoming PRs and pings/assigns the maintainers.
> 
> Does this sound reasonable?

What do we do with PRs effectively creating new subareas?

What do we do with tools/misc and similar?

How can I mark a package «feel free to ping me for review/ask for 
help/etc., but I also trust any willing NixPkgs committer to apply
a change that is not obvoiusly bad and keeps the thing building» 
(this is meaningful for many small leaf packages, I think).

For small things the key (in my obviously wrong opinion) thing we lack 
is even more manpower for keeping them up-to-date and not-bit-rotted; 
for core and complicated things, stability matters, of course.
