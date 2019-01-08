From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Tue, 08 Jan 2019 03:52:14 +0000
Message-ID: <53463.rc245870960@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r245870960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,99 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        Path of a file containing secrets (gpg passphrase, access key...). It
> +        is sourced before duplicity is run. For example, a file containing:
> +          export PASSPHRASE='...'
> +          export AWS_ACCESS_KEY_ID='...'
> +          export AWS_SECRET_ACCESS_KEY='...'

Wrap this with the `<programlisting>` xml attribute to make it look correctly in the docs (build them yourself to check).
