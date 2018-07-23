From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpish: init at 0.0.1
Date: Mon, 23 Jul 2018 16:14:19 +0000
Message-ID: <44016.rc204466434@nixpkgs.nixlore.dev>
In-Reply-To: <44016.patch.a2fafda55a30@nixpkgs.nixlore.dev>
References: <44016@nixpkgs.nixlore.dev> <44016.patch.a2fafda55a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44016#discussion_r204466434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/stumpish/default.nix b/pkgs/applications/window-managers/stumpish/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stumpwm";
> +    repo = "stumpwm-contrib";
> +    rev = "9f5f06652c480159ec57d1fd8751b16f02db06dc";
> +    sha256 = "1dxzsnir3158p8y2128s08r9ca0ywr9mcznivmhn1lycw8mg4nfl";
> +  };
> +
> +  phases = [ "buildPhase" "installPhase" "postFixup" ];

Manually setting phases is frowned upon https://github.com/NixOS/nixpkgs/issues/28910
