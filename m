From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Fri, 03 Nov 2017 03:18:46 +0000
Message-ID: <31119.rc148705183@nixpkgs.nixlore.dev>
In-Reply-To: <31119.rc148543462@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.rc148543462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148705183
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16229,24 +16229,13 @@ in {
>    };
>  
>    pygit2 = buildPythonPackage rec {
> -    name = "pygit2-0.25.1";
> +    name = "pygit2-${pkgs.libgit2.version}";

Well, it will break as the hash no longer matches so nothing stays silent.
