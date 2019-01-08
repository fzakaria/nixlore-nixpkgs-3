From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Tue, 08 Jan 2019 21:29:42 +0000
Message-ID: <53300.rc246158046@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245072638@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245072638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246158046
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

Well, the problem is that, if someone (maybe even future you) tries to override `preInstall`, it will not work without any warning. Nobody wants to have that kind of moment, so I think it would be better if you put those `runHook`s in.
