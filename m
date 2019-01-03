From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 3.7.1.0
Date: Thu, 03 Jan 2019 18:48:26 +0000
Message-ID: <53126.rc245095556@nixpkgs.nixlore.dev>
In-Reply-To: <53126.patch.a71b66fc4c4e@nixpkgs.nixlore.dev>
References: <53126@nixpkgs.nixlore.dev> <53126.patch.a71b66fc4c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53126#discussion_r245095556
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +      substituteInPlace "$file" \
> +        --replace "/bin/bash" "${bashInteractive}/bin/bash"
> +    done
> +  '';
> +  
> +  configurePhase = ''
> +    cd src/MEGASync/mega
> +    ./autogen.sh

please put the lines above in `preConfigure`.
