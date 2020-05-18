From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-libs: extract from stage-1 and turn into its own package
Date: Mon, 18 May 2020 16:07:09 +0000
Message-ID: <88070.rc426737661@nixpkgs.nixlore.dev>
In-Reply-To: <88070.patch.a9a141a10f32@nixpkgs.nixlore.dev>
References: <88070@nixpkgs.nixlore.dev> <88070.patch.a9a141a10f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88070#discussion_r426737661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -290,6 +290,8 @@ in
>  
>    fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
>  
> +  find-libs = callPackage ../development/tools/misc/find-libs { };

What is the use case for this? Note there are other tools like ldd-tree if you just want to use it as a tool.
