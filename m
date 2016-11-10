From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 21:14:27 +0000
Message-ID: <16540.rc87486844@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395137@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87486844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -39,5 +39,6 @@ in stdenv.mkDerivation rec {
>      rmdir $out/usr
>    '';
>  
> -  buildInputs = [ cmake zlib libxml2 libpng CoreServices CoreGraphics ImageIO ];
> -}
> \ No newline at end of file
> +  buildInputs = [ cmake zlib libxml2 libpng ninja ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices CoreGraphics ImageIO ];

That's really helpful. Honestly, I'm not sure what I was expecting it to do on Linux. I suppose I thought it might be able to just compile to the host without any modification. I think I always just assume it's compiling to the native environment. Is there any way to force clang to accept macOS args and extensions but actually compile to Linux, I wonder? Not that any one on Linux is dying to use Apple's "write" command or anything but it would be really interesting to see what happens.

We do have some "cross compiling" in Nixpkgs support. I really don't understand how it works enough to set it up, though. It would be really interesting to try to link this into xcbuild.
