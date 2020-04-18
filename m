From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: init at 0.90.1
Date: Sat, 18 Apr 2020 17:26:44 +0000
Message-ID: <84348.rc410726029@nixpkgs.nixlore.dev>
In-Reply-To: <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
References: <84348@nixpkgs.nixlore.dev> <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84348#discussion_r410726029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i 's|add_custom_command(TARGET postbuild POST_BUILD COMMAND ./strip-nix.sh)||' CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkgconfig

New packages should use `pkg-config`, not the alias.
