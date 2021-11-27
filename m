From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: add options for frequent snapshots of datasets
Date: Sat, 27 Nov 2021 06:01:12 +0000
Message-ID: <143781.rc757746142@nixpkgs.nixlore.dev>
In-Reply-To: <143781.patch.c02b3fa3fea5@nixpkgs.nixlore.dev>
References: <143781@nixpkgs.nixlore.dev> <143781.patch.c02b3fa3fea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143781#discussion_r757746142
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20211127060112.kOFhxfx_QhHMkq0-uU_a2NJVKUh-aTdGLETfwKEOfy0@z>

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -11,6 +11,21 @@ let
> [...]
> 
>    commonOptions = {
> +    frequent_period = mkOption {
> +      description = ''
> +        Period in minutes for frequent snapshots,
> +        <varname>services.sanoid.interval</varname> should be less than or equal to this
> +      '';
> +      type = with types; nullOr ints.unsigned;

```suggestion
      type = with types; nullOr (ints.between 1 59);
```
The documentation states that it doesn't make sense to use values larger than 59.
