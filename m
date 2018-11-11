From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sun, 11 Nov 2018 10:59:04 +0000
Message-ID: <31358.rc232483095@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc224967442@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc224967442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r232483095
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -368,7 +350,7 @@ in {
>        };
>  
>        secrets.secret = mkOption {
> -        type = types.str;
> +        type = types.path;

As per infinisil's suggestion
```suggestion
        type = types.changed "The secret is now stored in a file, rather than plain text, to avoid it being world-visible." types.str types.path;
```
