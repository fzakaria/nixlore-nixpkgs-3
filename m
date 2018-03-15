From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Thu, 15 Mar 2018 08:55:27 +0000
Message-ID: <36865.rc174712078@nixpkgs.nixlore.dev>
In-Reply-To: <36865.patch.7c0c888d820a@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev> <36865.patch.7c0c888d820a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#discussion_r174712078
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -1,36 +1,37 @@
> [...]
> -      --replace "/usr/local" ""
> -    substituteInPlace config.mk \
> +      --replace "/usr/local" "" \
>        --replace "WITH_WEBSOCKETS:=no" "WITH_WEBSOCKETS:=yes"
> +
> +    for d in lib lib/cpp src ; do
> +      substituteInPlace $d/CMakeLists.txt \
> +        --replace /sbin/ldconfig ldconfig

Oh man, why does debian still no put `/sbin` in the user's PATH. This is just broken.
