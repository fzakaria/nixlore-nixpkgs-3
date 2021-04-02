From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Fri, 02 Apr 2021 10:15:23 +0000
Message-ID: <82004.rc606174166@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r606174166
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    ++ lib.optional withVNCClientSupport "-DNM_WITH_VNC_CLIENT=ON"
> +    ++ lib.optional withSpice "-DNM_WITH_SPICE=ON"
> +    ++ lib.optional withNetworkMap "-DNM_WITH_NETWORK_MAP=ON"
> +    ++ lib.optional withDbus "-DNM_WITH_DBUS=ON";
> +
> +  preConfigure = ''
> +    patchShebangs .
> +    substituteInPlace CMakeLists.txt --replace 'USR_PREFIX "/usr"' "USR_PREFIX \"$(out)\""

I see upstream has improved a bit their usage of CMake, but this is still present, it'd be nice to try to contribute upstream a more non-FHS friendly change for their `CMakeLists.txt`.
