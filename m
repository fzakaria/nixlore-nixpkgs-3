From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Fri, 06 Dec 2019 16:28:29 +0000
Message-ID: <75106.rc354918201@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.f3f1526c317c@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.f3f1526c317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r354918201
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6593,6 +6593,14 @@ in {
>  
>    pony = callPackage ../development/python-modules/pony { };
>  
> +  sentencepiece = callPackage ../development/python-modules/sentencepiece {
> +    sentencepiece = pkgs.sentencepiece;

```suggestion
    inherit (pkgs) sentencepiece pkgconfig;
```
