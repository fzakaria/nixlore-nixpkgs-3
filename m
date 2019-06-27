From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Thu, 27 Jun 2019 22:26:05 +0000
Message-ID: <63692.rc298393561@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.ba849537d01a@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.ba849537d01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r298393561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3996,6 +4006,10 @@ in {
>    pylint = if isPy3k then callPackage ../development/python-modules/pylint { }
>             else callPackage ../development/python-modules/pylint/1.9.nix { };
>  
> +  pylint-django = disabledIf isPy27 (callPackage ../development/python-modules/pylint-django { });

I think it's preferred to move disable logic into the nix expression
```suggestion
  pylint-django = callPackage ../development/python-modules/pylint-django { };
```
