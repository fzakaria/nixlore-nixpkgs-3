From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/prosody: add authentication option (fixes #53134)
Date: Sat, 26 Jan 2019 13:38:00 +0000
Message-ID: <53308.rc251199649@nixpkgs.nixlore.dev>
In-Reply-To: <53308.rc251193004@nixpkgs.nixlore.dev>
References: <53308@nixpkgs.nixlore.dev> <53308.rc251193004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53308#discussion_r251199649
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

As it says in the commit message:
```
On existing
installations the next time a users user accounts will automatically
be upgraded from plain to hashed one-by-one as they log in.
```
