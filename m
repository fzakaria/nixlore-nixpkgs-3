From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Fri, 23 Aug 2019 19:43:06 +0000
Message-ID: <67363.rc317277005@nixpkgs.nixlore.dev>
In-Reply-To: <67363.rc317266469@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev> <67363.rc317266469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#discussion_r317277005
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -1,92 +1,115 @@
> [...]
>    version = "1.12.16";
> -  sha256 = "107ckxaff1cv4q6kmfdi2fb1nlsv03312a7kf6lb4biglhpjv8jl";
> -
> -self = stdenv.mkDerivation {
> -    name = "dbus-${version}";
> -    inherit version;
> -
> -    src = fetchurl {

I actually separated the actual changes into the first commits so it could be easy to read.
