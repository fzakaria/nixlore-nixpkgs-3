From: "Dema" <Dema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sun, 24 Nov 2019 07:26:42 +0000
Message-ID: <73957.rc349906707@nixpkgs.nixlore.dev>
In-Reply-To: <73957.rc349901356@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.rc349901356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r349906707
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/emacspeak/default.nix b/pkgs/applications/audio/emacspeak/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +# installPhase = ''
> +#   mkdir -p $out/share/emacs/site-lisp/emacspeak/servers/native-espeak
> +# '';
> +postInstall = ''
> +  cd servers/native-espeak
> +  make DESTDIR=$out install
> +  cd ../../

Yeah, there's a  separate Makefile that builds `tclespeak.so`. Main Makefile doesn't do install. It just prints message to add current folder to emacs config. Could you explain a bit about `placeholder`? `$out` is deprecated?
