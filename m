From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:12:00 +0000
Message-ID: <566475.rc4103506292@nixpkgs.nixlore.dev>
In-Reply-To: <566475.r5316297667@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.r5316297667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103506292
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925101200.4Cp8_5S2-lKvxk9HIJ0WfYnIgkG6iegtkRuRkMb5neM@z>

> diff --git a/pkgs/development/python-modules/sifts/default.nix b/pkgs/development/python-modules/sifts/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sifts" ];
> +
> +  meta = {
> +    description = "Simple full text and vector search engine Python library";
> +    homepage = "https://github.com/DavidMStraub/sifts";
> +    changelog = "https://github.com/DavidMStraub/sifts/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DavidMStraub/sifts/releases/tag/${finalAttrs.src.tag}";
```
