From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 15:52:50 +0000
Message-ID: <18380.rc85957494@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85957494
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -231,12 +231,21 @@ rec {
> [...]
> +          sameType = t.name == t'.name;
> +          bothHave = k: opt.options ? ${k} && res ? ${k};
> +      in
> +      if bothHave "default" ||
> +         bothHave "example" ||
> +         bothHave "description" ||
> +         bothHave "apply" ||
> +         bothHave "type" && (! typesMergeable)

nit: add parenthesis around this expression.  `(bothHave "type" && ...)`
