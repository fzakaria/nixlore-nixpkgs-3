From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irony-server: init at 'same-version-as-irony-of-chosen-elpa`
Date: Sat, 21 Jan 2017 00:28:50 +0000
Message-ID: <21815.rc97181752@nixpkgs.nixlore.dev>
In-Reply-To: <21815.patch.7ceca3dbbc70@nixpkgs.nixlore.dev>
References: <21815@nixpkgs.nixlore.dev> <21815.patch.7ceca3dbbc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21815#discussion_r97181752
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5094,6 +5094,8 @@ in
>  
>    intercal = callPackage ../development/compilers/intercal { };
>  
> +  irony-server = callPackage ../development/tools/irony-server/default.nix { };

I think it's better to pass in `irony` as an argument here instead of resolving it in the expression, eg.

```
irony-server = callPackage ../development/tools/irony-server/default.nix {
  inherit (emacsPackagesNg.melpaStablePackages) irony;
};
```
