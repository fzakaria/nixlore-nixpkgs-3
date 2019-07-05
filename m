From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 07:11:18 +0000
Message-ID: <64319.rc300564366@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300512918@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300512918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300564366
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,56 @@
> [...]
> +    if [[ $curSrc == *"clang"* ]]; then
> +      cp -r $curSrc ./all/clang
> +    elif [[ $curSrc == *"llvm"* ]]; then
> +      cp -r $curSrc ./all/llvm
> +    else
> +      cp -r $curSrc ./all/cling
> +    fi
> +  '';

Alright, let's leave this like this unless someone more experienced than me objects. (Because I also have no idea what the alternatives would be.)
