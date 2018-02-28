From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [WIP] anbox: init at 2018-01-06
Date: Wed, 28 Feb 2018 14:25:04 +0000
Message-ID: <33970.rc171259912@nixpkgs.nixlore.dev>
In-Reply-To: <33970.patch.e7f620c38e15@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev> <33970.patch.e7f620c38e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970#discussion_r171259912
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus-cpp/default.nix b/pkgs/development/libraries/dbus-cpp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-DDBUS_CPP_VERSION_PATCH=0"
> +  ];
> +
> +  patchPhase = ''
> +    truncate -s 0 tests/CMakeLists.txt
> +  '';
> +
> +  meta = with stdenv.lib; {

meta is incorrect
