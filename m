From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Mon, 03 Apr 2017 18:32:53 +0000
Message-ID: <24340.rc109491815@nixpkgs.nixlore.dev>
In-Reply-To: <24340.rc109481223@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.rc109481223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r109491815
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtwebengine/default.nix b/pkgs/development/libraries/qt-5/5.8/qtwebengine/default.nix
> @@ -41,18 +43,18 @@ qtSubmodule {
> [...]
>    '';
>  
> -  qmakeFlags = lib.optional enableProprietaryCodecs "WEBENGINE_CONFIG+=use_proprietary_codecs";
> +  qmakeFlags = optional enableProprietaryCodecs "WEBENGINE_CONFIG+=use_proprietary_codecs";
>  
>    propagatedBuildInputs = [
> -    dbus zlib minizip alsaLib snappy nss protobuf jsoncpp libevent
> +    #dbus zlib minizip snappy nss protobuf jsoncpp libevent

thx, i'll have to give qtwebengine and qtwebkit a special look by rewriting the sed-stuff i mentioned above. The main reason is that because of the the sed-stuff OpenGL and CoreFoundation cannot be propagated correctly.
