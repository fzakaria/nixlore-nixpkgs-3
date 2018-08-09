From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: Add darwin support
Date: Thu, 09 Aug 2018 18:19:45 +0000
Message-ID: <44829.rc209031187@nixpkgs.nixlore.dev>
In-Reply-To: <44829.r144965953@nixpkgs.nixlore.dev>
References: <44829@nixpkgs.nixlore.dev> <44829.r144965953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44829#discussion_r209031187
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/palp/darwin.patch b/pkgs/applications/science/math/palp/darwin.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/GNUmakefile
> ++++ b/GNUmakefile
> +@@ -15,7 +15,7 @@ MORI_SRC= MoriCone.c SingularInput.c
> + MORI_OBJ= $(MORI_SRC:.c=.o)
> + 
> + 
> +-CC=gcc
> ++CC=cc

I'd use `substituteInPlace` instead of a patch, it's pretty safe in this case and more likely to continue working in the future.
