From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 08 Dec 2026 14:42:08 +0000
Message-ID: <596488.rc4842470058@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.6bd6a5a3e04d@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.6bd6a5a3e04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r4842470058
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208144208.92Ot6zi5djzU6k4Jq7cAOIDHzNdhohC6GOoy_vBDvBE@z>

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

```suggestion
```

I think this can be dropped. I’m able to build `fex-dlls` without this (just keeping the version stuff).
