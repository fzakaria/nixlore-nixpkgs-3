From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fontc: 0.6.0 -> 1.0.0, switch to fetchFromGitHub, enable tests
Date: Mon, 14 Sep 2026 21:31:13 +0000
Message-ID: <561525.rc4009787337@nixpkgs.nixlore.dev>
In-Reply-To: <561525.patch.3987941934a5@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev> <561525.patch.3987941934a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525#discussion_r4009787337
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260914213113.bi_oV_0DMEl7Bpp3a2NTjM31jX6TyMjAzQtiL7STuVY@z>

> diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
> @@ -1,23 +1,23 @@
> [...]
>  
> -  cargoHash = "sha256-FLvEgIFgLE++59j5LeCRC4ptgRhAiDF7hani4Yh8kn0=";
> -
> -  # skip `cargo test` because source code from crates.io doesn't include necessary resources for testing
> -  doCheck = false;
> +  cargoHash = "sha256-xC+uQmVR9sDhmQXOX7DMFCif7KjSFpKGpXq/koTOHvw=";
>  
>    passthru.updateScript = nix-update-script { };

**suggestion:** The update bot might get stuck

This GitHub repository uses multiple tag formats.

https://github.com/user-attachments/assets/2d6b183d-1a9c-4e88-b066-beab5c068d75

I recommend adjusting `nix-update-script` with tag restriction to get correct bot PRs.
```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--use-github-releases"
      "--version-regex=^fontc-v([0-9.]+)$"
    ];
  };
```
