From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 22:17:35 +0000
Message-ID: <603919.rc4970006653@nixpkgs.nixlore.dev>
In-Reply-To: <603919.patch.94479f36f122@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.patch.94479f36f122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4970006653
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217221735.h3srOBcNc-2cgEIn-LbSG57XAgZxmI3EKkELXFjVywk@z>

> diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  libGL,
> +  libdrm,
> +  pipewire,
> +  pulseaudio,
> +  makeWrapper,
> +}:
> +
> +rustPlatform.buildRustPackage rec {


```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`rec` is no longer preferred; use `finalAttrs` instead. See #315337.
