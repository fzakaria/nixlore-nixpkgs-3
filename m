From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use of `throw` in all-packages.nix breaks nix-build with almost no information given
Date: Wed, 09 Aug 2017 15:28:18 +0000
Message-ID: <28076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28076
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In commit 25a3563102e2beeae64257671581c93a2ef6e4b0, the `activator` attribute was changed to:

```
  activator = throw ''
    Typesafe Activator was removed in 2017-05-08 as the actual package reaches end of life.

    See https://github.com/NixOS/nixpkgs/pull/25616
    and http://www.lightbend.com/community/core-tools/activator-and-sbt
    for more information.
  '';
```

This appears to completely break `nix-build`, as I get this exception no matter what I try to build, even though I'm not using the activator attribute anywhere. Further, when `throw` aborts `nix-build`, adding `--show-trace` gives no additional information about why I'm getting this error.

If I delete the `activator` attribute entirely, it fixes the problem, proving that I wasn't doing anything that actually needed the attribute value.  So, it seems that when `nix-build` goes to evaluate `all-packages.nix`, it encounters this throw and executes it, even though it's not a path that needs to be taken.

I see two aspects to this issue:

  - Using `throw` should not break `nix-build` on expressions that shouldn't be evaluating the throw.

  - If `throw` does occur, `--show-trace` should work, in order to find out why the throw is happening.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28076
