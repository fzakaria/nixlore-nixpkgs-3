From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 14:34:23 +0000
Message-ID: <27006.rc125163190@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125159335@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125159335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125163190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/cli.nix b/pkgs/applications/science/programming/scyther/cli.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cd src
> +    # Since we're not in a git dir, the normal command this project uses to create this file wouldn't work
> +    printf "#define TAGVERSION \"${source.rev}\"\n" >> version.h
> +
> +    # For some reason it doesn't use the C89 standard which would allow __inline__
> +    for file in *.*
> +    do
> +      substituteInPlace $file --replace "__inline__ " ""

The issue about this version.h file comes from the fact that the python script for its generation relies on being in a git repo (so it can check the tag/rev). This could be solved by doing a full checkout, but I don't think it's worth the build time dependency of python, considering the script [is dead simple](https://github.com/cascremers/scyther/blob/master/src/describe-version.py#L21-L45).

The issue with these `__inline__` attributes I have no idea how to solve, cmake is [supposed to use the C89 standard](https://github.com/cascremers/scyther/blob/master/src/CMakeLists.txt#L30-L32) but it doesn't for some reason. If somebody could show me how it's done that would be awesome.
