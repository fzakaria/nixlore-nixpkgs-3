From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 1.6.0 -> 2.1.0
Date: Sat, 11 Feb 2017 18:44:44 +0000
Message-ID: <22505.rc100674107@nixpkgs.nixlore.dev>
In-Reply-To: <22505.rc99708676@nixpkgs.nixlore.dev>
References: <22505@nixpkgs.nixlore.dev> <22505.rc99708676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22505#discussion_r100674107
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5931,7 +5931,9 @@ with pkgs;
>  
>    self = callPackage_i686 ../development/interpreters/self { };
>  
> -  spark = callPackage ../applications/networking/cluster/spark { };
> +  spark = spark_21;
> +  spark_16 = callPackage ../applications/networking/cluster/spark { version = "1.6.0"; };

@facundominguez ping re updating to latest version
