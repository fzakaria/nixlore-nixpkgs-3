From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Wed, 23 Dec 2026 15:41:58 +0000
Message-ID: <505237.rc5034851068@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r5034851068
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    # Nix sets CMAKE_INSTALL_LIBDIR to an absolute store path, which produces
> +    # broken doubled paths in getPluginInstallDir().  Force it to be relative.
> +    cmakeFlags = [ (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib") ];
> +
> +    buildInputs = [
> +      gz-cmake
> +      # zeromq's CMake target links libsodium by absolute path, so it becomes a
> +      # direct DT_NEEDED of anything linking gz-transport.

```suggestion
```
