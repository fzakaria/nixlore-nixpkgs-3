From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Tue, 05 May 2020 00:45:19 +0000
Message-ID: <86775.c623782827@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-623782827
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 Would you be able to come up with a minimal reproducible example of this?

------------------------------

@Ericson2314 I'm having a little trouble understanding what you're asking.

> This is an eval-time add-to-store that's the problem, right?

From reading @expipiplus1's issue, it sounds to me like the problem is that the entire contents of the source directory is added to `/nix/store`, instead of just the `.cabal` file.  (Although without a minimal reproducible example, it is hard to say exactly what @expipiplus1 is asking.)

It doesn't sound to me that being eval-time vs. build-time is particularly the problem, just that the entire source directory was added to the store instead of just the `.cabal` file.

> It seems hard to see how the derivation reference more stuff when the reference removed, right?

Are you referring to these lines in the diff posted above?

```diff
-             combinedPackages = pkgs.lib.filter
-              (input: pkgs.lib.all (p: input.outPath or null != p.outPath) selected);
+            combinedPackages = x: x;
```

This code is pretty complicated, and I'm not that familiar with it so I am hesitant to comment on it, but couldn't the old version be evaluating less stuff, depending on how `combinedPackages` is evaluated?

The new version of `combinedPackages` (`x: x`) effectively doesn't evaluate anything.  It just passes the input to the output.

The old version of `combinedPackages` evaluates `outPath` from everything in `selected`, as well as `outPath` from everything passed to `combinedPackages`.

While the new version (`x: x`) is referencing the same amount of things, it evaluates less.  My guess is that this is the cause of the issue @expipiplus1 is posting about (although without looking into the whole code for `shellFor`, it is difficult to see exactly what is going on).
