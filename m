From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Thu, 09 Nov 2017 05:44:15 +0000
Message-ID: <31241.rc149871208@nixpkgs.nixlore.dev>
In-Reply-To: <31241.patch.8272f99f9e12@nixpkgs.nixlore.dev>
References: <31241@nixpkgs.nixlore.dev> <31241.patch.8272f99f9e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31241#discussion_r149871208
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
> @@ -177,28 +176,41 @@ in {
> [...]
> +  # need to switch from postage to pgmanage in 17.09. However, just renaming the
> +  # options from services.postage to services.pgmanage will cause evaluation
> +  # failures for users which is not acceptable within a release branch. So we
> +  # keep the existing services.postage:
> +  options.services.postage = pgmanageOptions;
> +  # And define the defaults of the new services.pgmanage in terms of services.postage:
> +  options.services.pgmanage = flip mapAttrs pgmanageOptions (name: option:
> +    option // { default = config.services.postage.${name}; }

This will rebuild the manual every time a postage option is changed. Just setting the pgmanage options in the `config` attrset should be fine because using both interfaces shouldn't occur. To be safe, you would use `mkDefault` to set the pgmanage options.
