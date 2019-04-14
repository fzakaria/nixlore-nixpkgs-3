From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nahid-fonts:init at v0.3.0
Date: Sun, 14 Apr 2019 22:18:17 +0000
Message-ID: <58488.rc275176759@nixpkgs.nixlore.dev>
In-Reply-To: <58488.rc275176394@nixpkgs.nixlore.dev>
References: <58488@nixpkgs.nixlore.dev> <58488.rc275176394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58488#discussion_r275176759
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6552,9 +6554,6 @@ in
>    yaft = callPackage ../applications/misc/yaft { };
>  
>    yarn = callPackage ../development/tools/yarn  { };
> -  
> -  yarn2nix = throw "Use upstream https://github.com/moretea/yarn2nix";
> -  mkYarnPackage = yarn2nix;

I'm not sure what gives you an error. I will assume that you get some merge conflict because your original commit contains spurious whitespace changes that might have clashed with https://github.com/NixOS/nixpkgs/commit/32fc68db570144b9b4e05ee819067c412fa8a17d#diff-036410e9211b4336186fc613f7200b12.

There are many ways to fix this. I guess you could remake your commit from scratch:
```
git reset --soft HEAD
git reset
git add pkgs/data/fonts/nahid-fonts/default.nix
git add -p pkgs/top-level/all-packages.nix
# answer no to all hunks except one with "nahid-fonts = callPackage ../data/fonts/nahid-fonts { };"
git commit -m "nahid-fonts: init at v0.3.0"
git push -f
```
