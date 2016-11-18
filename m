From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Fri, 18 Nov 2016 12:03:41 +0000
Message-ID: <20507.rc88645656@nixpkgs.nixlore.dev>
In-Reply-To: <20507.patch.53fc7b8272cf@nixpkgs.nixlore.dev>
References: <20507@nixpkgs.nixlore.dev> <20507.patch.53fc7b8272cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507#discussion_r88645656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -50,4 +50,18 @@ in
> [...]
> +
> +
> +  /* YAML has been a strict superset of JSON since 1.2, so we
> +    * use toJSON. Before it only had a few differences referring
> +    * to implicit typing rules, so it should work with older
> +    * parsers as well.
> +    */
> +  toYAML = {}@args: toJSON args;

So this covers the whole range of yam? Interesting.

I used the following snippet in the past: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/telegraf.nix#L11
