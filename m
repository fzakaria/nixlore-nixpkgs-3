From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-navi: init at 0.2.3
Date: Mon, 26 Oct 2026 13:50:27 +0000
Message-ID: <575272.rc4377950809@nixpkgs.nixlore.dev>
In-Reply-To: <575272.patch.a9736956752d@nixpkgs.nixlore.dev>
References: <575272@nixpkgs.nixlore.dev> <575272.patch.a9736956752d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575272#discussion_r4377950809
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026135027.hxf7J_5huZxjFveYYNR6F_lvP-quAYhfs_bFjAJvmbU@z>

> diff --git a/pkgs/by-name/jj/jj-navi/package.nix b/pkgs/by-name/jj/jj-navi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Workspace navigation and management for Jujutsu";
> +    homepage = "https://github.com/eersnington/jj-navi";
> +    changelog = "https://github.com/eersnington/jj-navi/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/eersnington/jj-navi/releases/tag/${finalAttrs.src.tag}";
```

The `v` prefix stays in `src.tag`. Do not add another prefix before `${finalAttrs.src.tag}`.

Both expressions produce the same URL for the current source. However, using `finalAttrs.src`.tag ties the changelog directly to the tag used to fetch that source. If upstream changes its tag format, updating `src.tag` will also update the changelog URL, keeping both references consistent.
