From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Fri, 16 Feb 2018 19:23:34 +0000
Message-ID: <35046.rc168848149@nixpkgs.nixlore.dev>
In-Reply-To: <35046.patch.a57a9d65887b@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev> <35046.patch.a57a9d65887b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#discussion_r168848149
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  name = "sayonara-player-${version}";
> +
> +  src = fetchurl {
> +    url = "https://sayonara-player.com/sw/sayonara-player-${version}.tar.gz";
> +    sha256 = "1fl7zplnrrvbv1xm4g348bpd46jj39jvbm808hyjjq92i64wqg37";
> +  };
> +
> +  buildInputs = [ cmake qt5.qtbase qt5.qttools zlib taglib pkgconfig pcre gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly ];

At least `cmake` and `pkgconfig` can be made into `nativeBuildInputs`
