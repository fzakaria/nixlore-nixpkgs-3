From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 17:59:12 +0000
Message-ID: <27150.rc125715005@nixpkgs.nixlore.dev>
In-Reply-To: <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125715005
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -1,28 +1,30 @@
> [...]
>  
>    patchPhase = ''
> -    echo >commit_hash.txt ${commit}
> +    echo >commit_hash.txt ${rev}
>      echo >prerelease.txt
>      substituteInPlace deps/jsoncpp.cmake \
> -      --replace https://github.com/open-source-parsers/jsoncpp/archive/1.7.7.tar.gz ${jsoncpp}
> +      --replace ${jsoncppURL} ${jsoncpp}

Quotes.
