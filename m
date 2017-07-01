From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 09:37:30 +0000
Message-ID: <27006.rc125159335@nixpkgs.nixlore.dev>
In-Reply-To: <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125159335
X-GitHub-Login: 0xABAB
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

Please do an upstream PR for this, such that we don't need to patch it ourselves. The rest of your PR looks good enough.
