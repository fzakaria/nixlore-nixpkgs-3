From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add J-Link binary package for embedded debugging
Date: Mon, 27 Apr 2020 19:09:38 +0000
Message-ID: <80990.rc416077268@nixpkgs.nixlore.dev>
In-Reply-To: <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
References: <80990@nixpkgs.nixlore.dev> <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80990#discussion_r416077268
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jlink/default.nix b/pkgs/development/tools/jlink/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    patchelf --add-needed libudev.so.1 $out/JLink/libjlinkarm.so
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.segger.com/downloads/jlink";
> +    description = "SEGGER J-Link";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

Should this list the platforms from `architecture`? That is: `platforms = [ "x86_64-linux" "i686-linux" "armv7l-linux" ]`.
