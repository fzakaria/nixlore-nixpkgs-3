From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Mon, 29 Oct 2018 17:16:56 +0000
Message-ID: <49398.rc229020202@nixpkgs.nixlore.dev>
In-Reply-To: <49398.rc229011523@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev> <49398.rc229011523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#discussion_r229020202
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -78,6 +82,10 @@ rec {
>  
>      , ... } @ attrs:
>  
> +    # Check that the name is consistent with pname and version:
> +    assert lib.lists.all (name: builtins.hasAttr name attrs) ["name" "pname" "version"]
> +      -> lib.strings.hasSuffix "${attrs.pname}-${attrs.version}" attrs.name;

> I think not allowing both `pname` & `version` and `name` would lead to less confusion.

I (mostly) agree. However, that would require tree-wide changes to packages already using the following pattern:

```nix
mkDerivation rec {
  pname = "foo";
  version = "bar";
  name = "${pname}-${version}";

  # ...
}
``` 

Of which there are quite a few.

The follow-up to this PR is of course a series of PR's eliminating this pattern, but I don't think it should all be done in one PR (I tried to do that in the previous PR, and it went stale rather quickly, so I'd like to keep this PR relatively small).

After this all is fixed, I'd say we shouldn't even allow `pname` and `name`. 

> Also, use `lib.assertMsg` for this to add an error message.

Ah, yes, of course, fixing that!
