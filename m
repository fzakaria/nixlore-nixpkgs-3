From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.16
Date: Mon, 19 Feb 2018 10:56:29 +0000
Message-ID: <35163.rc169042486@nixpkgs.nixlore.dev>
In-Reply-To: <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
References: <35163@nixpkgs.nixlore.dev> <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35163#discussion_r169042486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3431,6 +3431,8 @@ with pkgs;
>  
>    macchanger = callPackage ../os-specific/linux/macchanger { };
>  
> +  mackup = callPackage ../tools/backup/mackup { };

You can use `python2Packages.callPackage` and specify the dependencies as arguments instead of `python2Packages`.
