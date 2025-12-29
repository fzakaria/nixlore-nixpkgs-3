From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lappverk: init at 0.1.0
Date: Mon, 29 Dec 2025 09:49:51 +0000
Message-ID: <474975.rc2650592253@nixpkgs.nixlore.dev>
In-Reply-To: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r2650592253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251229094951.Ak-ebBrxHk1Uu2mr8ZCt_PiATO368rpMDLoQeFizdqs@z>

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
