From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small refactoring in coqPackages
Date: Sat, 03 Nov 2018 17:54:32 +0000
Message-ID: <49456.rc230562605@nixpkgs.nixlore.dev>
In-Reply-To: <49456.patch.33face857abd@nixpkgs.nixlore.dev>
References: <49456@nixpkgs.nixlore.dev> <49456.patch.33face857abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49456#discussion_r230562605
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -54,7 +54,8 @@ in rec {
>  
>    mkCoqPackages = coq:
>      let self = mkCoqPackages' self coq; in
> -    filterCoqPackages coq self;
> +    if coq.doNotFilter or false then self

```suggestion
    if coq.doNotFilter then self
```
