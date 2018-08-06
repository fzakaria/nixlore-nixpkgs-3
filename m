From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Mon, 06 Aug 2018 16:54:17 +0000
Message-ID: <44136.rc207960207@nixpkgs.nixlore.dev>
In-Reply-To: <44136.patch.eca136ab1754@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev> <44136.patch.eca136ab1754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#discussion_r207960207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -188,6 +188,44 @@ rec {
> [...]
> +     Type:
> +       assertOneOf :: String -> ComparableVal -> List ComparableVal -> Bool
> +  */
> +  assertOneOf = name: val: xs: assertMsg
> +    (lib.elem val xs)
> +    "${name} must be one of ${
> +      lib.generators.toPretty {} xs}, but is: ${
> +        lib.generators.toPretty {} val}";

How about creating a more general `assertType`, which takes a type and calls `.check` on the value. Then this function is a specialization of it with `type = types.enum xs`.
