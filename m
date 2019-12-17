From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Tue, 17 Dec 2019 04:28:53 +0000
Message-ID: <68353.rc358591673@nixpkgs.nixlore.dev>
In-Reply-To: <68353.patch.1ce13f5743f1@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev> <68353.patch.1ce13f5743f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#discussion_r358591673
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -153,6 +153,20 @@ in
>                  Name of the user to ensure.
>                '';
>              };
> +          authentication_option = mkOption {
> +              type = types.str;

I'd suggest a more specific type:
```
with types; enum ["socket" "password"]
```
