From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urdfdom, console-bridge: init
Date: Thu, 21 May 2020 09:19:27 +0000
Message-ID: <85983.rc428541216@nixpkgs.nixlore.dev>
In-Reply-To: <85983.patch.1fd080cab36c@nixpkgs.nixlore.dev>
References: <85983@nixpkgs.nixlore.dev> <85983.patch.1fd080cab36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85983#discussion_r428541216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urdfdom/default.nix b/pkgs/development/libraries/urdfdom/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0wambq06d7dvja25zcv4agc055q9rmf3xkrnxy8lsf4nic7ra2rr";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ tinyxml boost ];
> +  propagatedBuildInputs = [ urdfdom-headers console-bridge ];
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR:PATH=lib" ];

Just to make sure I guessed correctly (it might worth putting this in a comment): Upstream assumes this cmake variable is pointing to a relative path to prefix and not the absolute path where Nix' is putting the absolute path there by default?
