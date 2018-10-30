From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Tue, 30 Oct 2018 10:13:00 +0000
Message-ID: <49398.rc229245455@nixpkgs.nixlore.dev>
In-Reply-To: <49398.patch.1f7fc09176dc@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev> <49398.patch.1f7fc09176dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#discussion_r229245455
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -78,6 +82,12 @@ rec {
>  
>      , ... } @ attrs:
>  
> +    # Check that the name is consistent with pname and version:
> +    assert lib.assertMsg
> +      (lib.lists.all (name: builtins.hasAttr name attrs) ["name" "pname" "version"]
> +        -> lib.strings.hasSuffix "${attrs.pname}-${attrs.version}" attrs.name)
> +      "mkDerivation: `name` must be consistent with `pname-version`";

I’d always include what the actual values are, otherwise they get lost in the stack traces. So in this case:
```
"mkDerivation: `name` ("${attrs.name}") must be consistent with `pname-version` ("${attrs.pname}-${attrs.version}").";
```
(untested)

<s>Though I still think the check should disallow having both `name` and `pname`/`version`.</s> Edit: missed your comment above, I agree.
