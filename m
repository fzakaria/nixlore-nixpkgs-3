From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 3.2.9 -> 3.4.4
Date: Tue, 13 Jun 2017 19:48:39 +0000
Message-ID: <26517.rc121779030@nixpkgs.nixlore.dev>
In-Reply-To: <26517.rc121284548@nixpkgs.nixlore.dev>
References: <26517@nixpkgs.nixlore.dev> <26517.rc121284548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26517#discussion_r121779030
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
> @@ -7,7 +7,7 @@
>  
>  with stdenv.lib;
>  
> -let version = "3.2.9";
> +let version = "3.4.4";

actually it should just fail:

    sha256sum mongodb-src-r3.4.4.tar.gz 
    09e962bf3428474b9790bbd464cb6176817f9da6121c30e096240dbb4d51c9f6  mongodb-src-r3.4.4.tar.gz

please update the hash accordingly and test your build! that is what the PR template is good for! 
- check the build
- check sandboxing
- test the resulting binary
