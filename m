From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Wed, 13 May 2020 02:12:21 +0000
Message-ID: <87219.rc424134023@nixpkgs.nixlore.dev>
In-Reply-To: <87219.patch.084bd32bad62@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev> <87219.patch.084bd32bad62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#discussion_r424134023
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -192,6 +193,17 @@ in
> [...]
>  
> +      logLinePrefix = mkOption {
> +        type = types.str;
> +        default = "[%p] ";
> +        example = "%m [%p] ";
> +        description = ''
> +          A printf-style string that is output at the beginning of each log line.
> +          Upstream default is '%m [%p] ', i.e. it includes the timestamp. We do

```suggestion
          Upstream default is <literal>'%m [%p] '</literal>, i.e. it includes the timestamp. We do
```
