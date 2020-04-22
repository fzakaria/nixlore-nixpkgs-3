From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Wed, 22 Apr 2020 01:21:49 +0000
Message-ID: <85317.rc412599950@nixpkgs.nixlore.dev>
In-Reply-To: <85317.rc409305793@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev> <85317.rc409305793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#discussion_r412599950
X-GitHub-Login: Ekleog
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

Just done at https://github.com/rss2email/rss2email/issues/110 ; but with the current maintenance status, I wouldn't raise too high hopes for a timely resolution, unless someone drops by and submits a PR.
