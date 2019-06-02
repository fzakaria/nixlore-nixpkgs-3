From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 02 Jun 2019 05:42:25 +0000
Message-ID: <62137.rc289626906@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc289532543@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc289532543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289626906
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  propagatedBuildInputs =  with python3Packages; [
> +    pycairo
> +    pygobject3
> +    python-vlc
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pympress \

are you able to reproduce https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-496641317 using the files below? I can do the source patching as you suggest, but I'd love to understand why `libvlc.so.5` can be found inside a nix-shell but not when the executable is run directly as perhaps if this is understood we can avoid source paching
