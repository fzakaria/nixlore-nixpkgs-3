From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.options: automatically generate example for booleans
Date: Mon, 31 Oct 2016 19:22:18 +0000
Message-ID: <18816.rc85813291@nixpkgs.nixlore.dev>
In-Reply-To: <18816.patch.d592d90fda41@nixpkgs.nixlore.dev>
References: <18816@nixpkgs.nixlore.dev> <18816.patch.d592d90fda41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18816#discussion_r85813291
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -93,16 +93,24 @@ rec {
> [...]
> +          if opt ? defaultText then { default = opt.defaultText; }
> +          else if opt ? default then { default = scrubOptionValue opt.default; }
> +          else { };
> +        docOptionExample =
> +          if opt ? example then { example = scrubOptionValue opt.example; }
> +          else if opt.type == lib.types.bool then
> +            { example = !docOptionDefault.default or false; }
> +          else if opt ? type && isBool (docOptionDefault.default or null) && opt.type.check (!docOptionDefault.default) then

In `opt.type.check (!docOptionDefault.default)`, the attribute `default` might not exists, and raise an error.
