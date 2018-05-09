From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: init at 2.11.0
Date: Wed, 09 May 2018 17:31:56 +0000
Message-ID: <40225.rc187116870@nixpkgs.nixlore.dev>
In-Reply-To: <40225.patch.8a9402c20718@nixpkgs.nixlore.dev>
References: <40225@nixpkgs.nixlore.dev> <40225.patch.8a9402c20718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40225#discussion_r187116870
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/IntelRealSense/librealsense/archive/v${version}.tar.gz";
> +    sha256 = "1q4yvwnpr2lslq1a33h4zr8g66zz49fsl3pzdwp52gfb6nwyb44a";
> +  };
> +
> +  nativeBuildInputs = [
> +    libusb

`nativeBuildInputs` targets the `build` platform during [cross-compilation](https://nixos.org/nixpkgs/manual/#chap-cross). Unless you use some utility from `libusb` during, it should  be moved to `buildInputs`.
