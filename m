From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 01:52:44 +0000
Message-ID: <53300.rc246237530@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245072638@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245072638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246237530
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
> @@ -0,0 +1,86 @@
> [...]
> +    make -C ${engine.src.name} version VERSION=${escapeShellArg engine.version}
> +  '';
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  checkTarget = "test";
> +
> +  installPhase = ''

A naive override of a phase without using `runHook` calls breaks pre- and post- hooks. This is not a consistent interface and can lead to unpleasant user experience. We could say that this is a bug in stdenv and we have to work around it. There is some work on improving this treewide: https://github.com/dezgeg/rfcs/blob/phase-changes/rfcs/0032-run-phase-changes-for-better-nix-shell-use.md

AFAIK there is no guideline for applying this workaround and you are right to point out the lack of consistency in its use across nixpkgs. And I do appreciate that it might make no sense for you to add it to your expression. I think, the only way to really resolve this would be to fix stdenv (e.g by means of RFC above).
