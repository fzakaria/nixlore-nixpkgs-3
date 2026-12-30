From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 22:34:56 +0000
Message-ID: <544657.rc5103771931@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102598961@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5103771931
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230223456.93wO47mgWt67mwAmet2TUmiHtlNob0SoOCIHIy8YRtU@z>

> diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    enableXWayland
> +    dbusSupport
> +    ;
> +}).overrideAttrs
> +  {
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +  }

@Guelakais wdym, [swayfx does the same](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sw/swayfx/package.nix). If the thing you don't like is the extra `overrideAttrs`, then as @PerchunPak brought up, the CI is the one requiring it
