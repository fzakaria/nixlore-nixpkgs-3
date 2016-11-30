From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 07:05:49 +0000
Message-ID: <20807.rc90178658@nixpkgs.nixlore.dev>
In-Reply-To: <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev> <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#discussion_r90178658
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -101,13 +174,21 @@ stdenv.mkDerivation rec {
>      # avrdude_bin is linked against libtinfo.so.5
>      mkdir $out/lib/
>      ln -s ${lib.makeLibraryPath [ncurses5]}/libncursesw.so.5 $out/lib/libtinfo.so.5
> +
> +    ${stdenv.lib.optionalString (withTeensyduino == true) "

Same as above - I think it would look nicer if it wasn't inlined but (conditionally) appended
