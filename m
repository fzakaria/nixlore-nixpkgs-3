From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 20:44:28 +0000
Message-ID: <84117.rc413317177@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413308533@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413308533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413317177
X-GitHub-Login: IvarWithoutBones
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

I think so. If its not already there it pulls it as a submodule, but for some reason that doesn't fix the issue so a system provided one is needed.
