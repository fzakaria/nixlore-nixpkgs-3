From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 4.1.3 -> 5.1.6
Date: Sun, 27 Dec 2026 06:55:08 +0000
Message-ID: <605665.rc5064974593@nixpkgs.nixlore.dev>
In-Reply-To: <605665.patch.28da833cfcc7@nixpkgs.nixlore.dev>
References: <605665@nixpkgs.nixlore.dev> <605665.patch.28da833cfcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605665#discussion_r5064974593
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -1,83 +1,55 @@
> [...]
> -    "test_wheel_includes_clip_legal_files"
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    # NativeHeifDecodeError: macOS could not render the HEIF image (in the sandbox)
> -    "test_decode_path_downscales_large_heic_to_min_side"
> -    "test_decode_path_returns_the_full_frame_by_default"
> -    "test_thumbnail_decode_matches_the_full_frame_decode"
> +  # the integration tests download the model on their first run

I had this instead of the cargoTestFlags

```nix
  preCheck = ''
    # skip e2e tests requiring network to download from huggingface
    rm tests/e2e.rs
    # skip tests requiring kitty instance
    rm tests/terminal.rs
  '';
```

in the PR I was going to open, but they both achieve the same goal and run 251 tests. I don't know which approach is better in this case.
