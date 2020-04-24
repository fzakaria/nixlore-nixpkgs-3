From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 02:22:52 +0000
Message-ID: <84117.rc414244666@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413308533@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413308533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414244666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Trick the configure system
> +  preConfigure = ''
> +    sed -n 's,^ *path = \(.*\),\1,p' .gitmodules | while read path; do
> +      mkdir "$path/.git"
> +    done
> +  '';
> +
> +  nativeBuildInputs = [ cmake libressl ];

It seems like it is built in either case.
