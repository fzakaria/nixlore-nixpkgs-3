From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Thu, 05 Jul 2018 07:24:04 +0000
Message-ID: <42864.rc200253628@nixpkgs.nixlore.dev>
In-Reply-To: <42864.patch.36aabb2bda4c@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev> <42864.patch.36aabb2bda4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#discussion_r200253628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -91,6 +91,7 @@ in stdenv.mkDerivation {
>    shellHook = ''
>      # to be able to run the resulting binary
>      export WIRESHARK_RUN_FROM_BUILD_DIRECTORY=1
> +    export QT_PLUGIN_PATH=${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}

If we wanted to add this, it should probably be conditional on `withQt`.
