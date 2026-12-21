From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Mon, 21 Dec 2026 19:10:23 +0000
Message-ID: <598685.rc5006493624@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.874a9832fbff@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.874a9832fbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r5006493624
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221191023.BA0ydqdpwa3nCPOXW6fopcOa5H9KW47wPAYkhq9TJZ8@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { extraArgs = [ "--subpackage=ui" ]; };
> +  };
> +
> +  meta = {
> +    description = "High-performance IDE for Jupyter notebooks";
> +    homepage = "https://zasper.io";
> +    changelog = "https://github.com/zasper-io/zasper/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/zasper-io/zasper/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
