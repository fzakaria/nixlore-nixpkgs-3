From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Mon, 19 Aug 2019 10:32:23 +0000
Message-ID: <66738.rc315142907@nixpkgs.nixlore.dev>
In-Reply-To: <66738@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#discussion_r315142907
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6157,6 +6157,8 @@ in {
>  
>    stringcase = callPackage ../development/python-modules/stringcase { };
>  
> +  vcard = callPackage ../tools/text/vcard { };

I would move the expression under python-modules, and then just add
```
disabled = isPy27;
```
to show that it's only python3 supported.

This would also mean removing python3Packages and importing the dependencies you need directly by name.
