From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml2rfc: init at 2.9.6
Date: Sun, 18 Mar 2018 07:40:43 +0000
Message-ID: <37304.rc175280158@nixpkgs.nixlore.dev>
In-Reply-To: <37304.rc175280015@nixpkgs.nixlore.dev>
References: <37304@nixpkgs.nixlore.dev> <37304.rc175280015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37304#discussion_r175280158
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20980,4 +20980,6 @@ with pkgs;
>    simplehttp2server = callPackage ../servers/simplehttp2server { };
>  
>    diceware = callPackage ../tools/security/diceware { };
> +
> +  xml2rfc = pythonPackages.callPackage ../tools/typesetting/xml2rfc { };

What about aws_shell, ddar, wakatime, pyprof2calltree, udocker, almonds, sc-controller? They seem to use `pythonPackages.callPackage` without parameters for dependencies. Am I missing something here?
