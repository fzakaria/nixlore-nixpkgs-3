From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:49:56 +0000
Message-ID: <66540.rc313202378@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313126060@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313126060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313202378
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    qtwebengine
> +    seadrive-daemon
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +  postInstall = ''
> +    makeWrapper ${seadrive-daemon}/bin/seadrive $out/bin/seadrive

Why does the `seadrive-gui` package require the `seadrive-daemon` executable you sit beside it? Another point you might consider documenting as it isn't intuitive why you would do such a thing.
