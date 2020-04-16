From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Thu, 16 Apr 2020 11:45:48 +0000
Message-ID: <85317.rc409492082@nixpkgs.nixlore.dev>
In-Reply-To: <85317.rc409305793@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev> <85317.rc409305793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#discussion_r409492082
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

Yeah, if I actually understood the code well I'd probably try to remove that requirement, but… I guess for now the concept is to just `chmod` the configuration file as non-root and point `rss2email` to it (or even, run it manually, as appears to be done in quite a few cases)
