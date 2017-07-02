From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11idle: init at unstable-2017-07-01
Date: Sun, 02 Jul 2017 20:06:26 +0000
Message-ID: <27062.rc125191262@nixpkgs.nixlore.dev>
In-Reply-To: <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev> <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062#discussion_r125191262
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +      src = fetchgit{ url = "git://orgmode.org/org-mode.git";
> +                      rev = "fbd865941f3105f689f78bf053bb3b353b9b8a23";
> +                      sha256 = "0ma3m48f4s38xln0gl1ww9i5x28ij0ipxc94kx5h2931zy7lqzvz"; };
> +      installPhase = "mkdir -p $out/bin; gcc -lXss -lX11 $src/contrib/scripts/x11idle.c -o $out/bin/x11idle";
> +      unpackPhase = ":";
> +      buildInputs = [ xlibs.libXScrnSaver xlibs.libX11 ];
> +      meta = {
> +           description = "Gather the current idle time from X11.";

I had to read this description two times to figure out what it meant. 

Please replace with `Compute consecutive idle time duration for current X session of current user with millisecond resolution`. In the long description mention that `Idle time passes when e.g. the user doesn't move the mouse or uses the keyboard.`
