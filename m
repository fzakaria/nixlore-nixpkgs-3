From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 16:35:01 +0000
Message-ID: <54425.rc249861234@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r195107648@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r195107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249861234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht.nix b/nixos/modules/services/misc/sr-ht.nix
> @@ -0,0 +1,771 @@
> [...]
> +    secret-key=CHANGEME
> +
> +    [network]
> +    ${optionalString (elem "meta" cfg.services) "meta=http://meta.sr.ht.local"}
> +    ${optionalString (elem "git" cfg.services) "git=http://git.sr.ht.local"}
> +    ${optionalString (elem "builds" cfg.services) "builds=http://builds.sr.ht.local"}
> +    ${optionalString (elem "todo" cfg.services) "todo=http://todo.sr.ht.local"}
> +    ${optionalString (elem "man" cfg.services) "man=http://man.sr.ht.local"}

As well as these URLs?
