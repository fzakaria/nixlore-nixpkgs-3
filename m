From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: add options for frequent snapshots of datasets
Date: Sat, 27 Nov 2021 05:55:00 +0000
Message-ID: <143781.rc757745751@nixpkgs.nixlore.dev>
In-Reply-To: <143781.patch.e917eee1dff4@nixpkgs.nixlore.dev>
References: <143781@nixpkgs.nixlore.dev> <143781.patch.e917eee1dff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143781#discussion_r757745751
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20211127055500.iswqkD6ktIUnybaaIfxu4N-W2208qsxRer11oD970EU@z>

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -11,6 +11,21 @@ let
> [...]
> +        <varname>services.sanoid.interval</varname> should be less than or equal to this
> +      '';
> +      type = with types; nullOr ints.unsigned;
> +      default = null;
> +    };
> +
> +    frequently = mkOption {
> +      description = "Number of frequently snapshots.";

```suggestion
      description = "Number of frequent snapshots.";
```

Sounds more grammatically correct, and this is what the documentation calls them.
