From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:35:03 +0000
Message-ID: <65480.rc315815702@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315801203@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315801203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315815702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
> +    ++ lib.optional enableKioPluginSupport kio
> +    ++ lib.optional enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]
> +  ;
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  cmakeFlags = lib.optionals (enablePlasmoidSupport == false) ["-DNO_PLASMOID=ON"]

Done.
