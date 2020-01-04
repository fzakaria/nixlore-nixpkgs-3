From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tsocks: Add types to the options
Date: Sat, 04 Jan 2020 18:45:00 +0000
Message-ID: <76939.rc363049094@nixpkgs.nixlore.dev>
In-Reply-To: <76939.patch.caa9ce1caac4@nixpkgs.nixlore.dev>
References: <76939@nixpkgs.nixlore.dev> <76939.patch.caa9ce1caac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76939#discussion_r363049094
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/torify.nix b/nixos/modules/services/security/torify.nix
> @@ -25,6 +25,7 @@ in
>      services.tor.tsocks = {
>  
>        enable = mkOption {
> +        type = lib.types.bool;

```suggestion
        type = types.bool;
```
There is a `with lib` at the top of the module.
