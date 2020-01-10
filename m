From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 17:11:28 +0000
Message-ID: <77444.rc365339203@nixpkgs.nixlore.dev>
In-Reply-To: <77444.r341302207@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.r341302207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365339203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -813,7 +813,7 @@ in {
>  
>    mail-parser = callPackage ../development/python-modules/mail-parser { };
>  
> -  mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/core.nix { });
> +  mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/default.nix { });

generally disable logic goes into the package itself.

also, if the filename is default.nix, you can just specify a directory
```suggestion
  mailman = callPackage ../servers/mail/mailman { };
```
