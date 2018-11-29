From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Thu, 29 Nov 2018 16:40:02 +0000
Message-ID: <51236.rc237565382@nixpkgs.nixlore.dev>
In-Reply-To: <51236.rc237548083@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev> <51236.rc237548083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#discussion_r237565382
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1140,6 +1140,8 @@ with pkgs;
>  
>    cfdyndns = callPackage ../applications/networking/dyndns/cfdyndns { };
>  
> +  cht-sh = callPackage ../tools/misc/cht.sh { };

I'd say yes. `cht.sh` is interpreted as `cht = { sh = <your package>; };` and this can be fairly confusing IMHO
