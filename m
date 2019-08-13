From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:24:01 +0000
Message-ID: <66540.rc313198796@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313125440@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313125440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313198796
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        sha256 = "0b2syswiq3cvfbdvi4lbca15c31lilxnahax4a4b4qxi5fcab7h5";
> +      };
> +    in ''
> +      tar xf '${debian}'
> +      patches="$patches $(cat debian/patches/series | grep -v '^$\|^#' \
> +                          | grep -v '^20d6d445.patch' \
> +                          | grep -v '^dh-autoreconf' | sed 's|^|debian/patches/|')"
> +    '';

This libevent_2_0 is actually from a [previous nixpkgs revision](https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix). I haven't touched the code itself.
