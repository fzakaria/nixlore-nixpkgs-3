From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Sat, 05 Dec 2026 15:38:43 +0000
Message-ID: <595963.rc4811740950@nixpkgs.nixlore.dev>
In-Reply-To: <595963.patch.be74dc0e4382@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.patch.be74dc0e4382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r4811740950
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205153843.Ny092hPwXzCeT9uA_fkfSPTN9ZBxgfdLazZIaUdvgA0@z>

> diff --git a/pkgs/by-name/mo/mod_auth_openidc/package.nix b/pkgs/by-name/mo/mod_auth_openidc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-7OABctSDC3ex7t3m5inMARPZ3TDvYI4Qei3CHQnYez0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    libtool

libtool can be dropped here and the arguments. autoreconfHook already provides what the build needs. (Confirmed by building without it.)
