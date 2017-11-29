From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 29 Nov 2017 21:43:45 +0000
Message-ID: <31150.rc153923781@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153923781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,125 @@ checksum can be then take from the failed build.
> [...]
> +    hello = attrs: {
> +      buildInputs = [ myPackage ];
> +    };
> +  };
> +in
> +
> +hello_0_1_0.override { crateOverrides = overrides; };
> +```

I would some more information about `overrides` after the example:

```markdown
`crateOverrides` is expected to be a attribute set, 
where the key is the crate name without version number and the value a function.
The function gets all attributes passed to `buildRustCrate` as first argument
and returns a set that contains all attribute that should be overwritten.
```
