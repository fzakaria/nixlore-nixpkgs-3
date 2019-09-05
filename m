From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: build with python3 by default
Date: Thu, 05 Sep 2019 03:14:12 +0000
Message-ID: <68110.rc321058731@nixpkgs.nixlore.dev>
In-Reply-To: <68110@nixpkgs.nixlore.dev>
References: <68110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68110#discussion_r321058731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21205,11 +21205,14 @@ in
> [...]
>      guile = guile_2_0;
> +    pythonPackages = python3Packages;
>    };
>  
>    weechat = wrapWeechat weechat-unwrapped { };
>  
> -  weechatScripts = dontRecurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
> +  weechatScripts = dontRecurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts {

dontRecurseIntoAttrs is now the default, I think the implementation now is just the id function `drv: drv`
```suggestion
  weechatScripts =  callPackage ../applications/networking/irc/weechat/scripts {
```
