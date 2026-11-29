From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 29 Nov 2026 01:22:29 +0000
Message-ID: <594575.rc4729553797@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.32f38766e233@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.32f38766e233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r4729553797
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129012229.i9HTQMustF3JbErGGpm0dXgMDtLSB7RoSg7PEUL6zzo@z>

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -144,8 +152,13 @@
> [...]
>    withRemote ? true,
> +  withReport ? true,
>    withResolved ? true,
> +  # Enable Rust components (currently systemd-keyring-setup). Upstream does not
> +  # support Rust when cross-compiling yet.
> +  withRust ? lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,
>    withShellCompletions ? true,
> +  withSleep ? true,

The 'hibernate' option now depends on 'sleep', so you might also want to add `withHibernate` with a `withHibernate -> withSleep` assertion. https://github.com/systemd/systemd/blob/v263-rc1/meson.build#L1832
