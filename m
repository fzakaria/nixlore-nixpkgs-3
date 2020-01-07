From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Tue, 07 Jan 2020 16:03:06 +0000
Message-ID: <70138.rc363820917@nixpkgs.nixlore.dev>
In-Reply-To: <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r363820917
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -65,6 +65,10 @@ rec {
>        # definition values and locations (e.g. [ { file = "/foo.nix";
>        # value = 1; } { file = "/bar.nix"; value = 2 } ]).
>        merge ? mergeDefaultOption
> +    , # Whether this type has a value representing nothingness. If it does,
> +      # this should be a value of the form { value = <the nothing value>; }
> +      # If it doesn't, this should be {}
> +      emptyValue ? {}

I suppose a nested field is used to express the optional nature of `emptyValue`, which can already be expressed with an optional field.

```
args@{ emptyValue ? null }: {
  # ...
} // lib.optionalAttrs (args ? "emptyValue") {
  inherit emptyValue;
}
```

Although construction is a bit cumbersome, we remove an indirection and some ambiguity.
