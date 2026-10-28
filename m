From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Wed, 28 Oct 2026 13:15:07 +0000
Message-ID: <570118.rc4400983835@nixpkgs.nixlore.dev>
In-Reply-To: <570118.patch.324dd572e706@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev> <570118.patch.324dd572e706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#discussion_r4400983835
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028131507.Hy0LZpU48sw5TOAWPWYAvirvlITcB_qkNszz1KaeOIc@z>

> diff --git a/pkgs/by-name/st/strata/package.nix b/pkgs/by-name/st/strata/package.nix
> @@ -0,0 +1,307 @@
> [...]
> +  '';
> +
> +  # nix-update does not refresh STRATA_BUILD_COMMIT; update it to the release
> +  # commit and review all downstream patches before accepting a version bump.
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/lgse/strata/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/lgse/strata/releases/tag/${finalAttrs.src.tag}";
```

Both expressions produce the same URL for the current source. However, using `finalAttrs.src.tag` ties the changelog directly to the tag used to fetch that source. If upstream changes its tag format, updating `src.tag` will also update the changelog URL, keeping both references consistent.
