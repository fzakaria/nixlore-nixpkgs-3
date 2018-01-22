From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 22 Jan 2018 22:35:19 +0000
Message-ID: <34167.rc163089568@nixpkgs.nixlore.dev>
In-Reply-To: <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163089568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4514,6 +4514,10 @@ with pkgs;
>      quazip = quazip_qt4;
>    };
>  
> +  screenkey = callPackage ../applications/video/screenkey {

Better use `python2Packages.callPackage`. Then you can leave out line 4518.
