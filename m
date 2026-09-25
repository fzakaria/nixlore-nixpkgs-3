From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:00:08 +0000
Message-ID: <566475.rc4103397587@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.dab5a170ce77@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.dab5a170ce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103397587
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925100008.oDuUsvXpkIYqwmZDiB1t2ey2i4M79cZj7YLVP05vea4@z>

> diff --git a/pkgs/by-name/gr/gramps-webapi/package.nix b/pkgs/by-name/gr/gramps-webapi/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  pythonImportsCheck = [ "gramps_webapi" ];
> +
> +  meta = {
> +    description = "RESTful web API for Gramps, the backend of Gramps Web";
> +    homepage = "https://www.grampsweb.org/";
> +    changelog = "https://github.com/gramps-project/gramps-web-api/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```

https://github.com/gramps-project/gramps-web-api/blob/99f5eff60f35dbcda5574bb03056219491e53267/pyproject.toml#L8
