From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 15:13:33 +0000
Message-ID: <77444.rc365280689@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.0b9835dc90b6@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.0b9835dc90b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365280689
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15244,8 +15244,12 @@ in
>  
>    labelImg = callPackage ../applications/science/machine-learning/labelimg { };
>  
> +  mailman = python3.pkgs.callPackage ../servers/mail/mailman/wrapped.nix { };
> +
>    mailman-rss = callPackage ../development/python-modules/mailman-rss { };
>  
> +  inherit (python3.pkgs) mailman-web;

```
mailman-web = with python3.pkgs; toPythonApplication mailman-web;
```
