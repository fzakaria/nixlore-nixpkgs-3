From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: ignore pnpm-lock.yaml in all directories
Date: Thu, 19 Nov 2026 12:44:33 +0000
Message-ID: <590057.rc4628875080@nixpkgs.nixlore.dev>
In-Reply-To: <590057.patch.bd8ac8701d59@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev> <590057.patch.bd8ac8701d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057#discussion_r4628875080
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119124433.1zzpnNPbLvFbk1IbXUczlPAxEO7X_3I1cOxV9vDfoWA@z>

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -16,7 +16,7 @@
>        "*.patch"
>        "*.diff"
>        "package-lock.json"
> -      "pnpm-lock.yaml"
> +      "*/pnpm-lock.yaml"

Does this need a recursive glob (double astrix)?
```suggestion
      "**/pnpm-lock.yaml"
```
