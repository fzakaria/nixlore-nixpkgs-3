From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Wed, 03 Jun 2020 10:05:18 +0000
Message-ID: <88012.rc434455193@nixpkgs.nixlore.dev>
In-Reply-To: <88012.rc434272864@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.rc434272864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r434455193
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    chmod 644 $MOZCONFIG
> +
> +    substituteInPlace $MOZCONFIG \
> +      --replace "mk_add_options PYTHON=/usr/bin/python2" "mk_add_options PYTHON=${python2}/bin/python2" \
> +      --replace "mk_add_options AUTOCONF=/usr/bin/autoconf-2.13" "mk_add_options AUTOCONF=${autoconf213}/bin/autoconf" \
> +      --replace 'mk_add_options MOZ_OBJDIR=$HOME/build/wbobjects/' "" \
> +      --replace "ac_add_options --x-libraries=/usr/lib64" "ac_add_options --x-libraries=${lib.makeLibraryPath [ xorg.libX11 ]}" \
> +      --replace "_BUILD_64=1" "_BUILD_64=${lib.optionalString stdenv.hostPlatform.is64bit "1"}"

And this comment is also in https://git.nuegia.net/webbrowser.git/tree/doc/mozconfig.example , so it should be good.
