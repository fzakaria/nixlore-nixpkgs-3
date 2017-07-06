From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Thu, 06 Jul 2017 06:14:49 +0000
Message-ID: <27152.rc125818308@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125818308
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -31,11 +31,12 @@ stdenv.mkDerivation rec {
> [...]
>      "-DHDF4_ENABLE_NETCDF=OFF"
> -    "-DHDF4_ENABLE_SZIP_ENCODING=ON"
> -    "-DHDF4_ENABLE_SZIP_SUPPORT=ON"
>      "-DHDF4_ENABLE_Z_LIB_SUPPORT=ON"
>      "-DHDF4_BUILD_FORTRAN=OFF"
>      "-DJPEG_DIR=${libjpeg}"
> +  ] ++ stdenv.lib.optionals (szip != null) [
> +    "-DHDF4_ENABLE_SZIP_ENCODING=ON"

> @phile314-fh I don't subscribe to the idea that the rest of nixpkgs has reached perfection and I  absolutely hate comparison arguments, because they are almost always wrong and uninformed. Your version is particularly annoying, because you just hope you grepped enough. So, instead of just implementing exactly what I asked for (which is just two conditionals(!)), you thought it was a better idea to ignore my lengthy and extremely detailed response and basically tell me to go fuck myself.

> If your goal was for me to like you, you failed miserably.

@0xABAB You completely misunderstood me here. I asked for an example of another package which uses your approach  for three reasons. Mostly because I disagree with your approach, so having another example demonstrates to me that your suggestion is actually Nixpkgs policy and will be accepted. Second, comparative arguments *are* useful to ensure consistency of a code base. Third, it will also give me a code example on how to achieve this. 

So I have read your arguments and I believe I understand your position, but I have disagreed and simply asked you to elaborate on your position.

> Perhaps I shouldn't have expected more from this "first time contributor".

Please stop using such discouraging and belittling language! (Btw, I am not a first time contributor...)
