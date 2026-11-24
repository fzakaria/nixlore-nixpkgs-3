From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 3.1.1 -> 4.7.1
Date: Tue, 24 Nov 2026 16:08:07 +0000
Message-ID: <592630.rc4682894651@nixpkgs.nixlore.dev>
In-Reply-To: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev> <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630#discussion_r4682894651
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124160807.PAc4ubPmvOX9cwHsD1miWwKSIT8O0eB-zPV8thZRMgQ@z>

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -50,34 +110,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
> +        sed -nE 's/^version = ".*\+(.*)"$/\1/p'
>      )
> +
> +    if [ "$cefVersion" != "${cef.version}" ]; then
> +      echo "karere: Cargo.lock wants CEF '$cefVersion', but karere-cef is ${cef.version}" >&2
> +      exit 1
> +    fi

Taken from:
https://github.com/NixOS/nixpkgs/blob/2786a2a72088ecf32aea5b3ec52099e6a7cff78f/pkgs/by-name/re/readest/package.nix#L140-L150
