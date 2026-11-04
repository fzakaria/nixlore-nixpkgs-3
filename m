From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger-lsp: init at 0.4.2
Date: Wed, 04 Nov 2026 05:33:17 +0000
Message-ID: <582971.rc4463977672@nixpkgs.nixlore.dev>
In-Reply-To: <582971.patch.0a500bda7dfc@nixpkgs.nixlore.dev>
References: <582971@nixpkgs.nixlore.dev> <582971.patch.0a500bda7dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582971#discussion_r4463977672
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104053317.VuTK6Sa-7k6GztYVa0mAuXyoArW9Xz_bbBKDPvcx-hI@z>

> diff --git a/pkgs/by-name/hl/hledger-lsp/package.nix b/pkgs/by-name/hl/hledger-lsp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language server and formatter for hledger journal files";
> +    homepage = "https://github.com/juev/hledger-lsp";
> +    changelog = "https://github.com/juev/hledger-lsp/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/juev/hledger-lsp/releases/tag/${finalAttrs.src.tag}";
```
