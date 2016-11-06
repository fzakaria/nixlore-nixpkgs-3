From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volnoti: init at git-2019-09-26
Date: Sun, 06 Nov 2016 09:35:41 +0000
Message-ID: <20175.rc86682361@nixpkgs.nixlore.dev>
In-Reply-To: <20175.patch.ec6477d87aca@nixpkgs.nixlore.dev>
References: <20175@nixpkgs.nixlore.dev> <20175.patch.ec6477d87aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20175#discussion_r86682361
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/volnoti/default.nix b/pkgs/applications/misc/volnoti/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "4af7c8e54ecc499097121909f02ecb42a8a60d24";
> +    sha256 = "155lb7w563dkdkdn4752hl0zjhgnq3j4cvs9z98nb25k1xpmpki7";
> +  };
> +
> +  patches = [ ./dbus-headers-fix.patch ];
> +
> +  preConfigure = ''
> +   ./prepare.sh

This script just runs `autoreconf`, which `autoreconfHook` already takes care of so can remove the `preConfigure` field completely.
