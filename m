From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 07 Feb 2018 10:01:00 +0000
Message-ID: <34687.rc166568593@nixpkgs.nixlore.dev>
In-Reply-To: <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r166568593
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ''
> +      mkdir -p $out
> +      fakeroot -- bash libinput-gestures-setup -d "$out" install
> +      mv $out/usr/bin $out/bin-unwrapped
> +      mv $out/usr/share $out/share
> +      rmdir $out/usr
> +      mkdir $out/bin
> +      sed -i "s,/usr/bin/,,g" $out/share/applications/*.desktop

1. Very minor nitpick - you might as well use ```substituteInPlace``` which handles the escaping for you. 
2. If you're replacing the ```Exec=``` line, please provide the full path to the binary in ```/nix/store```
