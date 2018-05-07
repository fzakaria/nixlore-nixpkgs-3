From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Mon, 07 May 2018 04:18:54 +0000
Message-ID: <39923.rc186323825@nixpkgs.nixlore.dev>
In-Reply-To: <39923.patch.a282854145b7@nixpkgs.nixlore.dev>
References: <39923@nixpkgs.nixlore.dev> <39923.patch.a282854145b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39923#discussion_r186323825
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glogg/default.nix b/pkgs/applications/misc/glogg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ qt5.qmake boost ];
> +
> +  qmakeFlags = [ "glogg.pro" ];
> +
> +  installCommand = ''
> +    make install INSTALL_ROOT=$out

I don't think this will be run. ```installCommand``` is not used.
