From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 18 Nov 2016 08:49:06 +0000
Message-ID: <20128.rc88618201@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc88534999@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc88534999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r88618201
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10223,6 +10223,8 @@ in
>  
>    riak = callPackage ../servers/nosql/riak/2.1.1.nix { };
>  
> +  stanchion = callPackage ../servers/nosql/riak-cs/stanchion.nix { };

Is it, though? Now that `erlang_basho_R16B03` is in the main repo, it doesn't make much sense to use anything but that. Also, this package doesn't work with any interpreter but R16|R17. What if a user passes in a faulty interpreter?
