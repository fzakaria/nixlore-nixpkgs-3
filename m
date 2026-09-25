From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:09:02 +0000
Message-ID: <566475.rc4103477422@nixpkgs.nixlore.dev>
In-Reply-To: <566475.r5316297667@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.r5316297667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103477422
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925100902._c5ghth09XE9CVOHYozEEfBZUBDI2Ed2aUqFRi9TICQ@z>

> diff --git a/pkgs/development/python-modules/gramps-ql/default.nix b/pkgs/development/python-modules/gramps-ql/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gramps_ql" ];
> +
> +  meta = {
> +    description = "GQL - the Gramps Query Language";
> +    homepage = "https://github.com/DavidMStraub/gramps-ql";
> +    changelog = "https://github.com/DavidMStraub/gramps-ql/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DavidMStraub/gramps-ql/releases/tag/${finalAttrs.src.tag}";
```
