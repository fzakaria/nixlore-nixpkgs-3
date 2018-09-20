From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Thu, 20 Sep 2018 18:16:53 +0000
Message-ID: <46674.rc219267223@nixpkgs.nixlore.dev>
In-Reply-To: <46674.patch.1c0d44a56e11@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev> <46674.patch.1c0d44a56e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#discussion_r219267223
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    deepClone = true;
> +    sha256 = "0lgw8iyz57qc2l9nvn054cpsl3piik4n63gw7bp7rpci03xazi9j";
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +  installPhase = ''
> +    make clean
> +    make dist CPPFLAGS="${extraBuildFlags}" BUILD_CONFIG_NAME="-${buildConfigName}"

Isn't the `dist` target the build phase? If so, you should use `buildFlags = [ "dist" ]` instead, along with passing the flags via `makeFlags = [ "CPPFLAGS=..." "..." ];` or via `buildFlags` as well. (buildFlags is applied to only the build phase, while makeFlags to all other make phases as well), while using the install phase for the install only. This should also remove the need to `make clean` (you probably put it there because the default build phase calls `make` without any arguments).
