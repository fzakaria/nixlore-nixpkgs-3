From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/customisation.nix: add addToPassthru
Date: Tue, 04 Feb 2020 19:19:28 +0000
Message-ID: <77466.rc374871597@nixpkgs.nixlore.dev>
In-Reply-To: <77466.rc374866369@nixpkgs.nixlore.dev>
References: <77466@nixpkgs.nixlore.dev> <77466.rc374866369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77466#discussion_r374871597
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -159,6 +159,27 @@ rec {
> [...]
> +         (addToPassthru
> +           { name = "foo"; value = "bar"; }
> +           pkgs.hello).passthru.foo
> +         => "bar"
> +    */
> +    addToPassthru =
> +      # field to add
> +      {name, value}:

No, just `addToPassthru = passthrus: ... { passthru = old.passthru or {} // passthrus; }`
