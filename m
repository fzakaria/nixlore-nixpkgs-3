From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml2rfc: init at 2.9.6
Date: Sun, 18 Mar 2018 07:31:40 +0000
Message-ID: <37304.rc175280015@nixpkgs.nixlore.dev>
In-Reply-To: <37304.patch.3315a549bf2a@nixpkgs.nixlore.dev>
References: <37304@nixpkgs.nixlore.dev> <37304.patch.3315a549bf2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37304#discussion_r175280015
X-GitHub-Login: FRidh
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

either use `pythonPackages.callPackage` and make sure there are parameters for all dependencies, or use `callPackage` and pass in only `python` and `stdenv`.
