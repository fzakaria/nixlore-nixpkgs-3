From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utox: 0.13.1 -> 0.16.1
Date: Thu, 02 Nov 2017 04:01:21 +0000
Message-ID: <31072.rc148439068@nixpkgs.nixlore.dev>
In-Reply-To: <31072.patch.5826097522a2@nixpkgs.nixlore.dev>
References: <31072@nixpkgs.nixlore.dev> <31072.patch.5826097522a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31072#discussion_r148439068
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/utox/default.nix b/pkgs/applications/networking/instant-messengers/utox/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +    sha256 = "0ak10925v67yaga2pw9yzp0xkb5j1181srfjdyqpd29v8mi9j828";
>    };
>  
>    buildInputs = [
>      libtoxcore dbus libvpx libX11 openal freetype
>      libv4l libXrender fontconfig libXext libXft filter-audio
> -    libsodium
> +    libsodium libopus check

I am assuming that ```check``` is for the ```checkPhase```. Can we add it to ```checkInputs``` instead then? Alternatively, ```nativeBuildInputs```.
