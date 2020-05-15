From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcamoid: init at 8.7.1
Date: Fri, 15 May 2020 11:02:05 +0000
Message-ID: <86261.rc425726997@nixpkgs.nixlore.dev>
In-Reply-To: <86261.patch.f3050a68318a@nixpkgs.nixlore.dev>
References: <86261@nixpkgs.nixlore.dev> <86261.patch.f3050a68318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86261#discussion_r425726997
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/webcamoid/default.nix b/pkgs/applications/video/webcamoid/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    v4l-utils
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig qmake ];
> +
> +  qmakeFlags = [ 
> +    "Webcamoid.pro" 
> +    "INSTALLQMLDIR=$(out)/lib/qt/qml"

Please take a look into `${placeholder "out"}` to replace `$(out)`.
