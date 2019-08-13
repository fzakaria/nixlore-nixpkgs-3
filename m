From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:06:11 +0000
Message-ID: <66540.rc313196326@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313152644@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313152644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313196326
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  deblibssl = callPackage ../deblibssl {};
> +in stdenv.mkDerivation rec {
> +  version = "7.52.1";
> +  pname = "deblibcurl";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl3_7.52.1-5+deb9u9_amd64.deb";

The nixpkgs libcurl is not compatible with the seadrive-daemon binary. Same goes for the other bundled Debian libraries.
