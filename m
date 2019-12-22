From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Sun, 22 Dec 2019 13:16:07 +0000
Message-ID: <66234.rc360704953@nixpkgs.nixlore.dev>
In-Reply-To: <66234.rc341804340@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev> <66234.rc341804340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#discussion_r360704953
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1702,7 +1702,7 @@ in {
>  
>    branca = callPackage ../development/python-modules/branca { };
>  
> -  bugwarrior = callPackage ../development/python-modules/bugwarrior { };
> +  bugwarrior = disabledIf isPy27 (callPackage ../development/python-modules/bugwarrior { });

Can you please explain or link an example?
