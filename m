From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Fri, 23 Aug 2019 20:29:38 +0000
Message-ID: <67357.rc317291203@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317291203
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      owner = "f4exb";
> +      repo = "sdrangel";
> +      rev = "ec22056cbf43f1150c610fd14df447cdadeadd45";
> +      sha256 = "05vijflnydl10l0h7ib6pwi06fmg6k740vcbkm0g5293s2z85j14";
> +      fetchSubmodules = false;
> +    };
> +    buildInputs = [
> +      cmake gcc pkgconfig glew opencv3 libusb boost libopus limesuite libav libiio

`cmake` and `pkgconfig` go into `nativeBuildputs`. `gcc` is included in `stdenv` and can be removed.
