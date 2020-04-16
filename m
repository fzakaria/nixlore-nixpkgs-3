From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Thu, 16 Apr 2020 12:29:31 +0000
Message-ID: <85317.rc409516436@nixpkgs.nixlore.dev>
In-Reply-To: <85317.patch.a235ef6f073c@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev> <85317.patch.a235ef6f073c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#discussion_r409516436
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -93,9 +93,11 @@ in {
> [...]
>      services.rss2email.config.to = cfg.to;
>  
> -    systemd.tmpfiles.rules = [
> -      "d /var/rss2email 0700 rss2email rss2email - -"
> -    ];
> +    system.activationScripts.rss2email = lib.stringAfter [ "users" ] ''
> +      if [ -e /var/rss2email -a ! -e /var/lib/rss2email ]; then
> +          mv /var/rss2email /var/lib/rss2email

I suppose this script can be optionally included depending on state version?
The tmpfiles rules line above needs to be changed to `/var/lib/rss2mail` because new users won't have this directory yet.
