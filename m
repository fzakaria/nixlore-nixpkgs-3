From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Tue, 28 Apr 2020 18:23:15 +0000
Message-ID: <86070.rc416828706@nixpkgs.nixlore.dev>
In-Reply-To: <86070.patch.882000f2b8c5@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.patch.882000f2b8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r416828706
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3687,6 +3687,8 @@ in
>  
>    gitfs = callPackage ../tools/filesystems/gitfs { };
>  
> +  gitin = callPackage gitAndTools.gitin;

```suggestion
  gitin = gitAndTools.gitin;
```

Otherwise, `nix-build -A gitin` fails with:

```
error: expression does not evaluate to a derivation (or a set or list of those)
```
