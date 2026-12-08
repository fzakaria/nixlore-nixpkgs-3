From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 08 Dec 2026 14:48:39 +0000
Message-ID: <596488.rc4842562135@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc4842470058@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc4842470058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r4842562135
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208144839.Aks5DlrEWCjIBhiBzmS8t1LK-eIzl48FjtXU9vV-DWs@z>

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

I'll look into this tomorrow. It's currently 1am in my TZ
