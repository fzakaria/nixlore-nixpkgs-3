From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Tue, 08 Nov 2016 17:46:35 +0000
Message-ID: <20218.rc87044343@nixpkgs.nixlore.dev>
In-Reply-To: <20218.rc86756680@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev> <20218.rc86756680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#discussion_r87044343
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -354,6 +328,18 @@ in
>          ";
>        };
>  
> +      config = mkOption {
> +        type = with types; attrsOf (either bool (either str (listOf str)));

I think this option is a good way to have some advantages from both sides. If I'd use attrs, what would `{ test = { foo = bar; }; }` be? The postfix config has flags: "yes" and "no", lists: comma seperated strings and usual strings. This type allows a good abstraction for it.
