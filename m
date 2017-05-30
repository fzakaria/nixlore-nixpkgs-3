From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmi: init at 3e4114
Date: Tue, 30 May 2017 07:37:45 +0000
Message-ID: <26162.rc119029156@nixpkgs.nixlore.dev>
In-Reply-To: <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
References: <26162@nixpkgs.nixlore.dev> <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26162#discussion_r119029156
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0vbmrj0ij19i55afkqj64q7sgh0scpwk3c99qx6p6gn1qcy2wdss";
> +  };
> +
> +  buildInputs = [ glib xen which libvirt ];
> +  nativeBuildInputs = [ yacc bison flex libtool autoconf automake pkgconfig ];
> +
> +  preConfigure = ''
> +    ./autogen.sh

use `autoreconfHook` instead?
