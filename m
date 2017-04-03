From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Mon, 03 Apr 2017 17:49:12 +0000
Message-ID: <24340.rc109481223@nixpkgs.nixlore.dev>
In-Reply-To: <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r109481223
X-GitHub-Login: acowley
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

Maybe we should delete this line if each dependency is listed elsewhere.
