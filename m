From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Mon, 12 Aug 2019 20:58:46 +0000
Message-ID: <66540.rc313125440@nixpkgs.nixlore.dev>
In-Reply-To: <66540.patch.a7fc2fae54b9@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.patch.a7fc2fae54b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313125440
X-GitHub-Login: alexarice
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

Can this not be done with fetch patch and patches
