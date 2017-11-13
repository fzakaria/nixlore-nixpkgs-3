From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Mon, 13 Nov 2017 13:17:46 +0000
Message-ID: <31478.rc150535063@nixpkgs.nixlore.dev>
In-Reply-To: <31478.rc150240930@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.rc150240930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150535063
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6253,6 +6253,7 @@ with pkgs;
>    scala_2_10 = callPackage ../development/compilers/scala/2.10.nix { };
>    scala_2_11 = callPackage ../development/compilers/scala/2.11.nix { };
>    scala_2_12 = callPackage ../development/compilers/scala { jre = jre8; };
> +  scala_dotty = callPackage ../development/compilers/scala/dotty.nix { jre = jre8;};

The idea was to put it next to "standard" scala... But simply `dotty` is fine as well. 

I guess that it will disappear anyway with scala 3.0 coming out one day. Isn't it a problem to create such an ephemeral package? On the other hand, anyone using it should be aware of it...
