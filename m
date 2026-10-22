From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayberry: init at 0.8.32
Date: Thu, 22 Oct 2026 14:05:18 +0000
Message-ID: <577043.rc4349302502@nixpkgs.nixlore.dev>
In-Reply-To: <577043.patch.79c35a430d7c@nixpkgs.nixlore.dev>
References: <577043@nixpkgs.nixlore.dev> <577043.patch.79c35a430d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577043#discussion_r4349302502
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022140518.wFhp5Ft2O-qQOoiAqmVKsbGGFJ8ydySxuMSebPoepYk@z>

> diff --git a/pkgs/by-name/ma/mayberry/package.nix b/pkgs/by-name/ma/mayberry/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Federated library branch daemon for Mayberry";
> +    homepage = "https://joinmayberry.com/";
> +    changelog = "https://github.com/SoFriendly/mayberry-branch/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/SoFriendly/mayberry-branch/releases/tag/${finalAttrs.src.tag}";
```

Both approaches generate the same URL for the reviewed source. However, the latter directly links the changelog to the source tag. If upstream updates its tag format, changing `src.tag` once will update the changelog URL as well.
