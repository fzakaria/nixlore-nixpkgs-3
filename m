From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Tue, 29 Jan 2019 05:23:52 +0000
Message-ID: <54231.rc251695298@nixpkgs.nixlore.dev>
In-Reply-To: <54231.rc251197254@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.rc251197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r251695298
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -692,6 +692,8 @@ in {
>  
>    python-utils = callPackage ../development/python-modules/python-utils { };
>  
> +  pythonparser = disabledIf (pythonAtLeast "3.7") (callPackage ../development/python-modules/pythonparser { });

I documented the reason in the commit message. The lexer explicitly refuses to process Python code that is indicated to be Python 3.7, and the tests fail.

I used `disabledIf` because I saw it used elsewhere in the file, but keeping that information with the rest of the package data makes sense, I just wasn't aware of it. I'll use the `disabled` parameter instead.
