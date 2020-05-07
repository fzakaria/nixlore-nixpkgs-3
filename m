From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Thu, 07 May 2020 18:14:41 +0000
Message-ID: <84826.c625416402@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-625416402
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another datatpoint. I actually think buildRustPackage is buggy in its current form. cargo-vendor doesn't seem to be byte-reproducible.

Can you provide some examples?  I have rebuilt `buildRustPackage` cargo vendor directories  hundreds of times on machines with no binary cache and have yet to see a problem.  A couple rare cases have issues with Apple's filesystem representing unicode characters in filenames differently than Linux, resulting in different hashes between the platforms, but that's a consistent failure that needs to be fixed in the expression, not a flake.

You can check by running this, replacing `ripgrep` with the package you want to check:

```
nix-build -A ripgrep.cargoDeps --check
```

---

> It also means that we are not using the versions of dependencies that were tested by upstream.
>
> > This is trading potential bugs for potential security issues, which is a massive problem with these lock formats.

Checking in thousands of lines of generated nix expression fetcher code that can't be easily read or reviewed by a human presents security problems of its own, though.
