From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Fri, 18 Dec 2026 10:33:37 +0000
Message-ID: <583340.rc4976188520@nixpkgs.nixlore.dev>
In-Reply-To: <583340.patch.427a5835e1ed@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.patch.427a5835e1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4976188520
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218103337.NOpjRiFn98xCRKTZyvGcU5U66Z__fxsDD2aCq7JbSMY@z>

> diff --git a/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ;
> +in
> +{
> +  imports = [
> +    # Not `lib.genericModules`: the `lib` module argument may come from a
> +    # different Nixpkgs version than this file.
> +    ../../../../../../../lib/modules/generic/assertions.nix
> +    (lib.modules.importApply ../../../../../../../lib/modules/generic/command-line.nix {

I completely understand your reasoning. Unfortunately, it’s quite difficult to adapt to this style of programming—especially when we’re working within `nixpkgs`. I think it would be much simpler if we just imported the main `lib` module from `nixpkgs` as `lib`—or, to be even more declarative, as (`libStd` /`libNixpkgs`). We could then pull in any other library modules from wherever else they might reside with other names (`libGhostunnel` fore exampel). That way, it’s clear what’s going on. Relying on file paths can easily lead to confusion—especially since we’re in a Linux environment, where someone might think: "Going up six directories just to dive back down into three others is way too cumbersome; I’ll just create a hard link!" You really don’t want your code structure to encourage people to resort to—how should I put this?—a kind of "dangerous pragmatism.". Even if this is a perfectly normal way of doing things among Nix programmers, it leaves me with an uneasy feeling. :/
