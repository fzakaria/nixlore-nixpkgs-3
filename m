From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Tue, 14 Apr 2026 20:35:17 +0000
Message-ID: <504436.rc3082282584@nixpkgs.nixlore.dev>
In-Reply-To: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3082282584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260414203517.rnZ0qIusUubMlCi6pWx3qHlNThiAfbxA4deKrMDqtTI@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-a+WKEWXC917SAOuOM6bGZuGHkvbwehNbo1tjhsjoAhE=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GitHub CLI extension to extract TODO comments from pull request diffs";
> +    homepage = "https://github.com/Suree33/gh-pr-todo";
> +    changelog = "https://github.com/Suree33/gh-pr-todo/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Suree33/gh-pr-todo/releases/tag/${finalAttrs.src.tag}";
```
