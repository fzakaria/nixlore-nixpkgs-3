From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Wed, 21 Aug 2019 07:46:32 +0000
Message-ID: <66738.rc316040041@nixpkgs.nixlore.dev>
In-Reply-To: <66738.rc315142907@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev> <66738.rc315142907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#discussion_r316040041
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6157,6 +6157,8 @@ in {
>  
>    stringcase = callPackage ../development/python-modules/stringcase { };
>  
> +  vcard = callPackage ../tools/text/vcard { };

I believe that error is because when you use `pythonPackages`, `toPythonApplication` tries to check that it can run your application with python 2, sees that this is disabled, then runs an error.
