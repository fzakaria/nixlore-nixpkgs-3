From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 08 Dec 2026 14:47:46 +0000
Message-ID: <596488.rc4842549353@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc4842519440@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc4842519440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r4842549353
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208144746.CiAJDHCAGhq0TgRXfyYDkglid2qqCJ97hBaMMXQV1XI@z>

> diff --git a/pkgs/by-name/fe/fex-dlls/package.nix b/pkgs/by-name/fe/fex-dlls/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      extraArgs = [
> +        "--version-regex"
> +        "^FEX-(\\d+(?:\\.\\d+)?)$"
> +      ];
> +    };
> +
> +    meta = meta // {
> +      platforms = [ "aarch64-darwin" ];

Great. I was too tired to test this on Linux. If this runs, then there's nothing to worry about; ref to func `get_core_id_regs_arm64()` in ``dlls/ntdll/unix/system.c``

I'll rebase this tomorrow.
