From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add authentication option (fixes #53134)
Date: Fri, 24 May 2019 19:21:31 +0000
Message-ID: <61051.rc287487452@nixpkgs.nixlore.dev>
In-Reply-To: <61051.patch.387d85b2716b@nixpkgs.nixlore.dev>
References: <61051@nixpkgs.nixlore.dev> <61051.patch.387d85b2716b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61051#discussion_r287487452
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -422,6 +422,13 @@ in
>          description = "List of administrators of the current host";
>        };
>  
> +      authentication = mkOption {
> +        type = types.str;
> +        default = "internal_hashed";
> +        example = "internal_plain";

Is `internal_hashed` the default if not set?

And if there are few enough options, a `types.enum [ "internal_hashed" ... ]` would work well here.
