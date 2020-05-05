From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] More flexible systemd expression for minimal builds
Date: Tue, 05 May 2020 18:29:50 +0000
Message-ID: <72802.rc420320126@nixpkgs.nixlore.dev>
In-Reply-To: <72802.rc420178878@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev> <72802.rc420178878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802#discussion_r420320126
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,35 +1,75 @@
> [...]
> +, withLogind ? true
> +, withHostnamed ? true
> +, withLocaled ? true
> +, withNetworkd ? true
> +, withTimedated ? true
> +, withTimesyncd ? true
> +, withHwdb ? true
> +, withEfi ? stdenv.hostPlatform.isEfi

No, `hostPlatform` is indeed the system we're building for.

- `build` platform = system we're building on
- `host` platform = system we're building for
- `target` platform = (only relevant when building compilers) system targeted by the compiler we're building
