From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 15:15:30 +0000
Message-ID: <87914.rc426272612@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426265990@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426265990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426272612
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig qmake ];
> +  buildInputs = [ qtscript libjack2 ];
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';

Thanks for your hints!
the [documentation](https://github.com/corrados/jamulus/wiki/Installation-for-Linux#compile-this-bad-boy) claims

> The "make clean" is essential to remove the automatically generated Qt files which are present in the .tar.gz file and may not match the Qt version you are using.

but actually, it seems to work fine without (with the code from fetchFromGitHub), removed the custom buildPhase now.
Or should we keep it just-in-case?
