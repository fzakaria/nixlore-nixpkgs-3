From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-10-17
Date: Mon, 19 Oct 2026 03:55:21 +0000
Message-ID: <575781.rc4310186073@nixpkgs.nixlore.dev>
In-Reply-To: <575781.patch.0435e9cd33df@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev> <575781.patch.0435e9cd33df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#discussion_r4310186073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019035521.sE8aHSYAH6ozx7ONRGJQCbB0C2MX8ei2MjFWA-yRt4A@z>

> diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "Rust implementation of awk";
> +    homepage = "https://github.com/uutils/awk";
> +    license = lib.licenses.mit;
> +    mainProgram = "awk";
> +    maintainers = with lib.maintainers; [ kacper-uminski ];
> +    platforms = lib.platforms.unix;

```suggestion
```

This is likely not needed as `rustPlatform.buildRustPackage` already sets it.
