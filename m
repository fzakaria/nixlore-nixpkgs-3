From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Mon, 07 May 2018 14:57:02 +0000
Message-ID: <39923.rc186449409@nixpkgs.nixlore.dev>
In-Reply-To: <39923.rc186323825@nixpkgs.nixlore.dev>
References: <39923@nixpkgs.nixlore.dev> <39923.rc186323825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39923#discussion_r186449409
X-GitHub-Login: hlolli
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

Yes that's right, I can delete it and it will work. Will update my PR.
