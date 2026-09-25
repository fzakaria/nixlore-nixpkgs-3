From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:02:51 +0000
Message-ID: <566475.rc4103420878@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.f4daa5296862@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.f4daa5296862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103420878
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925100251.dTwUoSHwZ5kwiPjEmPwmNP22lGzr3-wNPRAk-ptgBXs@z>

> diff --git a/pkgs/development/python-modules/gedcom7/default.nix b/pkgs/development/python-modules/gedcom7/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gedcom7" ];
> +
> +  meta = {
> +    description = "GEDCOM 7 parser and serializer for Python";
> +    homepage = "https://github.com/DavidMStraub/python-gedcom7";
> +    changelog = "https://github.com/DavidMStraub/python-gedcom7/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DavidMStraub/python-gedcom7/releases/tag/${finalAttrs.src.tag}";
```
