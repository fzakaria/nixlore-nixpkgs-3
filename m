From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sun, 24 Nov 2019 18:17:11 +0000
Message-ID: <73957.rc349938273@nixpkgs.nixlore.dev>
In-Reply-To: <73957.rc349901356@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.rc349901356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r349938273
X-GitHub-Login: jonringer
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

but these three lines could be condensed to:
```
make -C servers/native-espeak DESTDIR=$out install
```
