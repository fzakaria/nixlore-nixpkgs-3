From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Thu, 17 Nov 2016 20:03:35 +0000
Message-ID: <20128.rc88534999@nixpkgs.nixlore.dev>
In-Reply-To: <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r88534999
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10223,6 +10223,8 @@ in
>  
>    riak = callPackage ../servers/nosql/riak/2.1.1.nix { };
>  
> +  stanchion = callPackage ../servers/nosql/riak-cs/stanchion.nix { };

I think it's better to override the erlang interpreter in the callPackage scope and just use the erlang attribute in the derivation.

```
  stanchion = callPackage ../servers/nosql/riak-cs/stanchion.nix {
    erlang = erlang_basho_R16B03;
  };
```
