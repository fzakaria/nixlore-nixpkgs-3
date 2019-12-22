From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Sun, 22 Dec 2019 13:49:44 +0000
Message-ID: <66234.rc360706704@nixpkgs.nixlore.dev>
In-Reply-To: <66234.rc341804337@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev> <66234.rc341804337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#discussion_r360706704
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -12,13 +12,13 @@ buildPythonPackage rec {
>      sha256 = "1pmznka5dxcdjfak0p1yh7lhfbfazmx8g9ysv57lsrkqy4n61qks";
>    };
>  
> -  buildInputs = [ mock unittest2 nose /* jira megaplan */ ];
> +  # buildInputs = [ mock unittest2 nose /* megaplan */ ];

I left it commented out, since it's unused, but renamed it to `checkInputs`.
