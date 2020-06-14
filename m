From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Sun, 14 Jun 2020 13:00:27 +0000
Message-ID: <85317.rc439827717@nixpkgs.nixlore.dev>
In-Reply-To: <85317.rc409305793@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev> <85317.rc409305793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#discussion_r439827717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -108,15 +110,16 @@ in {
>      in
>      {
>        preStart = ''
> -        cp ${conf} /var/rss2email/conf.cfg
> -        if [ ! -f /var/rss2email/db.json ]; then
> -          echo '{"version":2,"feeds":[]}' > /var/rss2email/db.json
> +        cp -f ${conf} /var/lib/rss2email/conf.cfg

alright - but this shouldn't block the PR.
