From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Mon, 11 Feb 2019 08:26:59 +0000
Message-ID: <55534.rc255407974@nixpkgs.nixlore.dev>
In-Reply-To: <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255407974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13621,6 +13621,8 @@ in
>  
>    mailman = callPackage ../servers/mail/mailman { };
>  
> +  mailman-rss = python3Packages.callPackage ../development/python-modules/mailman-rss { };

```suggestion
  mailman-rss = callPackage ../development/python-modules/mailman-rss { };
```
We prefer having `python3(Packages)` as argument so that Python packages can be overridden per application.
