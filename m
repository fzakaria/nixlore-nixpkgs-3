From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpointerbarrier: init at 17.10
Date: Mon, 23 Oct 2017 13:24:40 +0000
Message-ID: <30721.rc146262355@nixpkgs.nixlore.dev>
In-Reply-To: <30721.rc146258697@nixpkgs.nixlore.dev>
References: <30721@nixpkgs.nixlore.dev> <30721.rc146258697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30721#discussion_r146262355
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpointerbarrier/default.nix b/pkgs/tools/X11/xpointerbarrier/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/vain/xpointerbarrier/archive/v${version}.tar.gz";
> +    sha256 = "0jh9kn7yrc5khfwdrrciw7bf6bizyriw74h3a473gnbgnrcknm58";
> +  };
> +
> +  buildInputs = [ xorg.libX11 xorg.libXfixes xorg.libXrandr ];
> +
> +  makeFlags = "prefix=$(out)";

Yes it fails. I guess default have uppercase `PREFIX`.
