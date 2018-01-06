From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 06:05:31 +0000
Message-ID: <33459.rc160018764@nixpkgs.nixlore.dev>
In-Reply-To: <33459.rc160018576@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev> <33459.rc160018576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#discussion_r160018764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -12,22 +12,47 @@ stdenv.mkDerivation rec {
>      sha256 = "10swd3x576pinx33iwsbd4h15fbh2snmfxzcmab4c56nb08qlbrs";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [
> +    (fetchpatch {
> +      url = https://raw.githubusercontent.com/macports/macports-ports/master/net/libproxy/files/patch-libproxy-cmake.diff;

Actually, do we need every one of these patches? It is not like we are building Qt4 or Perl bindings. It would be nice if you could add a comment with an error produced without each patch.
