From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: 1.1.49 -> 2.38.2
Date: Mon, 14 Dec 2026 09:30:33 +0000
Message-ID: <597638.rc4910752850@nixpkgs.nixlore.dev>
In-Reply-To: <597638.patch.a96ed4df5ced@nixpkgs.nixlore.dev>
References: <597638@nixpkgs.nixlore.dev> <597638.patch.a96ed4df5ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597638#discussion_r4910752850
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214093033.kbYEtMtA0sIgPAECJ1Y1Y7RAyE_12IHP6n3Ay6Sq50c@z>

> diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
> @@ -5,50 +5,59 @@
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "CLI tool for saving a faithful copy of a complete web page in a single HTML file";
>      homepage = "https://github.com/gildas-lormeau/single-file-cli";
> -    license = lib.licenses.agpl3Only;
> +    changelog = "https://github.com/gildas-lormeau/single-file-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/gildas-lormeau/single-file-cli/releases/tag/${finalAttrs.src.tag}";
```
