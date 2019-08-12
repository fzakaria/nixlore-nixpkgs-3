From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 20:48:29 +0000
Message-ID: <66346.rc313121371@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313121371
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -47,7 +47,7 @@ in
>          '';
>        };
>        downloadDir = mkOption {
> -        type = types.string;
> +        type = types.str;

Perhaps
```suggestion
        type = types.path;
```
? Please ignore if this has been previously noted and dismissed.
