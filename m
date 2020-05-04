From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b4: init at 0.4.0
Date: Mon, 04 May 2020 05:19:14 +0000
Message-ID: <86558.rc419217467@nixpkgs.nixlore.dev>
In-Reply-To: <86558.rc419144638@nixpkgs.nixlore.dev>
References: <86558@nixpkgs.nixlore.dev> <86558.rc419144638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86558#discussion_r419217467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -490,6 +490,8 @@ in {
>  
>    azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
>  
> +  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };

buildPythonPackage will still show entry points as command line utilities, the difference is in downstream dependencies. Please read https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications
