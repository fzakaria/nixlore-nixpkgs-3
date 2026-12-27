From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:30:04 +0000
Message-ID: <594575.rc5066260195@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066260195
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227123004.hhLXzc2yNhvKNLGXoij5TFFPimLPOo1Juf_jq25N4yM@z>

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

We do not pull systemd-keyring-setup.service for now, perhaps, let's make it false until we have the first service using it? No strong opinion here.
