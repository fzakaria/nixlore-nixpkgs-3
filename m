From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dvdnavtex: init at 0.4.0
Date: Thu, 31 Dec 2026 22:12:49 +0000
Message-ID: <609935.rc5113125384@nixpkgs.nixlore.dev>
In-Reply-To: <609935.patch.a83ec035167b@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev> <609935.patch.a83ec035167b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935#discussion_r5113125384
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  passthru.tests.extraction = callPackage ./test.nix {
> +    dvdnavtex = finalAttrs.finalPackage;
> +  };
> +
> +  meta = {
> +    description = "Extract DVD-Video titles as VOB files and count navigation packets";
> +    homepage = "https://github.com/CraigWatt/dvdnavtex";
> +    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
