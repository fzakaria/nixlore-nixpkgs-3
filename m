From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 15:37:49 +0000
Message-ID: <596488.rc4874915402@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc4842470058@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc4842470058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r4874915402
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153749.Cac15-bXovHecCjU5o2ngu9whAcyLfemotzqkFJ7KEo@z>

> diff --git a/pkgs/by-name/fe/fex-dlls/package.nix b/pkgs/by-name/fe/fex-dlls/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      DLLEXPORT_FUNC(int, _isdigit_l, (int C, _locale_t)) {
> +        return C >= '0' && C <= '9';
> +      }
> +
> +      DLLEXPORT_FUNC(int, _isxdigit_l, (int C, _locale_t)) {
> +        return (C >= '0' && C <= '9') || (C >= 'a' && C <= 'f') || (C >= 'A' && C <= 'F');
> +      }
> +      EOF

> You also shouldn't modify UCRT as it's like modifying inside of `glibc`/`musl` which is just a really bad practice in general.

@eveeifyeve It doesn't modify the UCRT, the modification is targeted at https://github.com/FEX-Emu/FEX/blob/FEX-2612/Source/Windows/Common/CRT/String.cpp
