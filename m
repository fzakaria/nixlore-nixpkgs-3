From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs-base and ghcjs-prim versions seem inconsistent
Date: Fri, 08 May 2015 22:10:41 +0000
Message-ID: <7768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7768
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this error when comparing two `JSString` values using GHCJS 

```
Could not deduce (Eq JSString) arising from a use of ‘==’
```

I'm not sure exactly what is going on, but it seems like maybe this commit https://github.com/ghcjs/ghcjs-prim/commit/1d622ffecace0f56a73b7d32b71865d83fa2d496 is in play and this commit https://github.com/ghcjs/ghcjs-base/commit/bcd6988b07d99e7984de92857e87593e882642d3 isn't.

But from what I can tell ghcjs-prim is using the 7.10 branch, which doesn't have the commit removing the `Eq` instance. So, I'm a bit stumped.

@ryantrinkle @cstrahan any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7768
