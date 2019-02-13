From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Wed, 13 Feb 2019 19:31:04 +0000
Message-ID: <54090.rc256553509@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249581015@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249581015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r256553509
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  preConfigure = "mkdir -p build && cd build";
> +  nativeBuildInputs = [ pkgconfig qmake qttools ];
> +  qmakeFlags = [ "../Moolticute.pro" ];
> +  
> +  buildInputs = [ libusb1 qtbase qtwebsockets ];
> +
> +  doCheck = true;

removed
