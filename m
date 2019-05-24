From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add authentication option (fixes #53134)
Date: Fri, 24 May 2019 22:00:32 +0000
Message-ID: <61051.rc287526056@nixpkgs.nixlore.dev>
In-Reply-To: <61051.rc287487452@nixpkgs.nixlore.dev>
References: <61051@nixpkgs.nixlore.dev> <61051.rc287487452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61051#discussion_r287526056
X-GitHub-Login: ghost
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

As described in the commit message: Old installations will be changed to internal_hashed, if nothing else was specified in extraConfig. As described [here](https://prosody.im/doc/modules/mod_auth_internal_hashed#activating): "When you first activate hashed storage, user accounts will automatically be upgraded from plain to hashed one-by-one as they log in. "
