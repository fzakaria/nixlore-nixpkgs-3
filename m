From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklp: init at 1.3.4
Date: Tue, 23 Jun 2020 12:47:03 +0000
Message-ID: <82249.rc444195302@nixpkgs.nixlore.dev>
In-Reply-To: <82249.rc429533702@nixpkgs.nixlore.dev>
References: <82249@nixpkgs.nixlore.dev> <82249.rc429533702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82249#discussion_r444195302
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtklp/default.nix b/pkgs/tools/misc/gtklp/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libtool
> +    openssl
> +  ];
> +
> +  patches = [ ../gtklp/formatsec.patch ];
> +
> +  preConfigure = ''
> +    substituteInPlace include/defaults.h --replace "netscape" "firefox"

No, according to TODO browser support may be removed. Currently browser may be set in the GUI field, but `firefox` seems more sane default then `netscape`.
