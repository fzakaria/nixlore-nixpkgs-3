From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Thu, 06 Jul 2017 22:22:30 +0000
Message-ID: <27150.rc126030893@nixpkgs.nixlore.dev>
In-Reply-To: <27150.rc125715005@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.rc125715005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r126030893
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

@dbrock There are two levels of code injection possible. One is in the builder (it should be safe to modify the URL to any value) and the other is in CMake. 

I am not sure whether this level of correctness is actually achieved by the rest of NixPkgs and assuming you are just interested in getting this into NixPkgs, I am not the one holding back this PR, in case you were thinking that.
