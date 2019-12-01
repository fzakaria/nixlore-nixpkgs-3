From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Sun, 01 Dec 2019 13:42:51 +0000
Message-ID: <74297.rc352346149@nixpkgs.nixlore.dev>
In-Reply-To: <74297.patch.41e76cf5cdc8@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev> <74297.patch.41e76cf5cdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#discussion_r352346149
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -83,6 +113,245 @@ let
> [...]
> +        else  a
> +      ) extraExtensions;
> +
> +      policiesJson = builtins.toFile "policies.json"
> +        (builtins.toJSON enterprisePolicies);
> +
> +      mozillaCfg = builtins.toFile "mozilla.cfg" ''
> +// First line must be a comment

I think `''` strips indentation if it is equal throught the string, so no need to have zero indentation here
