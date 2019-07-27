From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Sat, 27 Jul 2019 13:50:15 +0000
Message-ID: <64891.rc307965791@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc307961548@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc307961548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r307965791
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "3b92847c576662732984ad791d6c7899a39f7787";
> +    sha256 = "0q19z0zx53pd237x529rif21kliklwzjrdddx8jfr9hgghjv9giq";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ glib pcre json-glib ];
> +  preConfigure = ''
> +    cmakeFlags="-DCHROMIUM_MANIFEST_DESTINATION=$out/etc/chromium/native-messaging-hosts \

> It would work fine if you set it to the environment variable $out and just hope that the shell fixes that up.

Exactly as experienced in that mailing list thread, the shell doesn't `eval`uate the value of this variable. However, your suggestion of using `placeholder` worked. Updating.
