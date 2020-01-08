From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.4.0 -> unstable-2020-01-05
Date: Wed, 08 Jan 2020 02:02:32 +0000
Message-ID: <75413.rc364035961@nixpkgs.nixlore.dev>
In-Reply-To: <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
References: <75413@nixpkgs.nixlore.dev> <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75413#discussion_r364035961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,57 +1,80 @@
> [...]
> -      -DREBUILD_SHADER=TRUE \
> -      -DXDG_STD=TRUE \
> -      ..
> -  '';
> +  cmakeFlags = [
> +    "-DBIN_DIR=${placeholder "out"}/bin"
> +    "-DCMAKE_BUILD_PO=TRUE"
> +    "-DCMAKE_BUILD_TYPE=Release"

This is default value with cmake setup hook.
