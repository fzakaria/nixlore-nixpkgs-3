From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 15:18:33 +0000
Message-ID: <24610.rc110931314@nixpkgs.nixlore.dev>
In-Reply-To: <24610.patch.fffcee35f9b2@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.patch.fffcee35f9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110931314
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -424,11 +424,11 @@ rec {
>         matchAttrs { cpu = { bits = 64; }; } sys
>         => true
>     */
> -  matchAttrs = pattern: attrs:
> -    fold or false (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
> +  matchAttrs = pattern: attrs: assert isAttrs pattern;

Can we remove the FIXME from the comment now?
