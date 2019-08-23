From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Fri, 23 Aug 2019 19:44:22 +0000
Message-ID: <67363.rc317277355@nixpkgs.nixlore.dev>
In-Reply-To: <67363.rc317266145@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev> <67363.rc317266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#discussion_r317277355
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -1,92 +1,115 @@
> [...]
> -                  && libSM != null;
> +  && libICE != null
> +  && libSM != null
> +;
>  
>  let
> +
> +dbus = stdenv.mkDerivation rec {

We want to reference `dbus` in `passthru` and this is the way to do that.
I just changed it from `self` and didn't indent it because it's not that easy to read when it's just let into it's self.
