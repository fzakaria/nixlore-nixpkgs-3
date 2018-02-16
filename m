From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Fri, 16 Feb 2018 19:13:44 +0000
Message-ID: <35008.rc168845834@nixpkgs.nixlore.dev>
In-Reply-To: <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev> <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#discussion_r168845834
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "${rev}";
> +    sha256 = "12yv56blm49qmshpk4mgc802bs51wv2ra87hmcbf2wxma39c45fy";
> +  };
> +
> +  postPatch = "substituteInPlace cap32.cfg --replace /usr/local $out";
> +
> +  meta = with stdenv.lib; {
> +    description = "a complete emulation of CPC464, CPC664 and CPC6128";

Please capitalize the description
