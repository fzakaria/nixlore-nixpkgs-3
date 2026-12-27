From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 13:22:22 +0000
Message-ID: <594575.rc5066482629@nixpkgs.nixlore.dev>
In-Reply-To: <594575.rc5066260195@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.rc5066260195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066482629
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -144,8 +150,13 @@
>    withPortabled ? true,
>    withQrencode ? true,
>    withRemote ? true,
> +  withReport ? true,
>    withResolved ? true,
> +  # Enable Rust components (currently systemd-keyring-setup). Upstream does not
> +  # support Rust when cross-compiling yet.
> +  withRust ? lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,

I'd rather have it in the package and then we can enable it via a PR to master.
