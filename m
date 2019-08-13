From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 04:02:13 +0000
Message-ID: <66540.rc313212151@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313202902@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313202902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313212151
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libuuid # Satisfies the 'mount' package requirement. Contains 'mount.pc'
> +    pcre
> +    qttools
> +    qtwebengine
> +    seadrive-daemon
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

[Looks like it defaults to Debug](https://github.com/haiwen/seadrive-gui/blob/master/CMakeLists.txt#L13). I also see that the related `seafile-client` package [sets this flag](https://github.com/NixOS/nixpkgs/blob/f5e4c981fc61be684e6478e209a8b2834b2d6e61/pkgs/applications/networking/seafile-client/default.nix#L22). I will add a comment to clarify.
