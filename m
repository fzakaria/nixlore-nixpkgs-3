From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcsfuse: init at v0.19.0
Date: Thu, 29 Sep 2016 14:48:27 +0000
Message-ID: <18980.rc81154292@nixpkgs.nixlore.dev>
In-Reply-To: <18980.rc81150981@nixpkgs.nixlore.dev>
References: <18980@nixpkgs.nixlore.dev> <18980.rc81150981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18980#discussion_r81154292
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gcsfuse/default.nix b/pkgs/tools/filesystems/gcsfuse/default.nix
> @@ -14,10 +14,14 @@ buildGoPackage rec {
>      sha256 = "1lj9czippsgkhr8y3r7vwxgc8i952v76v1shdv10p43gsxwyyi9a";
>    };
>  
> -  # Fully vendored, apparently.
> -  goDeps = null;
> +  propagatedBuildInputs = [ fuse ];

Technically, no; this is to ensure that `fusermount` is within arms' reach. I'm removing it here.
