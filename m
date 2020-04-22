From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 12:52:03 +0000
Message-ID: <85690.rc412954310@nixpkgs.nixlore.dev>
In-Reply-To: <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412954310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> -  cmakeFlags = [
> -    "-DLIBOBS_INCLUDE_DIR=${obs-studio}/include/obs"
> -    "-DLIBOBS_LIBRARIES=${obs-studio}/lib"
> -    "-DCMAKE_CXX_FLAGS=-I${obs-studio.src}/UI/obs-frontend-api"
> -    "-DOBS_SRC=${obs-studio.src}"
> +  cmakeFlags = with lib; [
> +    "-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"

This should be the default.
