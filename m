From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 18:16:02 +0000
Message-ID: <27150.rc125719344@nixpkgs.nixlore.dev>
In-Reply-To: <27150.rc125715005@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.rc125715005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125719344
X-GitHub-Login: dbrock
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

By the way, is there a "shellquote" function? Putting a variable reference in quotes when you know for sure that the value doesn't contain any special characters seems a bit paranoid, especially since theoretically it could still break if there was a quotation mark in the value?
