From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Mon, 03 Apr 2017 18:56:52 +0000
Message-ID: <24340.rc109497490@nixpkgs.nixlore.dev>
In-Reply-To: <24340.rc109481223@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.rc109481223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r109497490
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

Wow, that sounds unusual, I look forward to seeing what's going on!
