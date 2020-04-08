From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:42:59 +0000
Message-ID: <84122.rc405226162@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405226162
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -37,12 +36,12 @@ let
> [...]
> -      libName = baseNameOf origLibPath;
> -    }
> +  rec {
> +    preferLocalBuild = true;
> +    allowSubstitutes = false;
> +    origLibPath = providerConf.libPath;
> +    libName = baseNameOf origLibPath;
> +  }

should be indented
