From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 06:24:43 +0000
Message-ID: <554077.rc4986591143@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4986591143
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219062443.7P3kiruG-M9jAfgJfoLceTEF5uiZG8Wek5pJdU5b8Ug@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  env.CGO_ENABLED = 1;
> +
> +  ldflags = [
> +    "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;

```suggestion
  doCheck = true;
```
Please. We don't want broken, untestable packages in nixpkgs. If tests fail, add a `disabledTests` with the disabled test and a comment, why they fail.
