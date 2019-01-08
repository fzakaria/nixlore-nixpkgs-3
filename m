From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Tue, 08 Jan 2019 23:35:19 +0000
Message-ID: <53300.rc246203791@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245072638@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245072638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246203791
X-GitHub-Login: msteen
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

I am still not convinced, because you will have to check the package definition anyway to make sure you are not overwriting any existing `preInstall`. And since only few packages add those `runHook` calls, it is probably better to not assume adding such a phase will just work, instead it is best to always check the package definition. Is there some guideline stating they should be added? Any other arguments to change my mind? I would love to know, so far I have asked twice on the IRC, but gotten no response. However since you seem to feel strongly about it and it does not have any other effect on the build, I have added them where possible.
