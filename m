From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Thu, 19 Jul 2018 15:04:16 +0000
Message-ID: <41340.c406308828@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406308828
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@i-am-the-slime Do you need the solution for NixOS or other distros?

### For other distros

For other distros, the easiest is to clone stack from [git](https://github.com/commercialhaskell/stack), check out the release tag you want, and change the [`extra-deps` entry for `Cabal` in `stack.yaml`](https://github.com/commercialhaskell/stack/blob/e812b82c3c3ebe580582011be0c602fdca42e7a8/stack.yaml#L21) to point at your fork of [cabal](https://github.com/haskell/cabal) at the same release tag but with the changes cherry-picked.

Here is a concrete example of that, picking my cabal fix on top of Cabal 2.2.0.1:

```diff
diff --git a/stack.yaml b/stack.yaml
index e6696b14..4c921f08 100644
--- a/stack.yaml
+++ b/stack.yaml
@@ -18,7 +18,10 @@ flags:
     supported-build: true
 extra-deps:
 - rio-0.1.1.0@rev:0
-- Cabal-2.2.0.1@rev:0
+- git: git@github.com:nh2/cabal.git
+  commit: 7cb409fe7433833a3a8aa4b38a5fb3c2e01a5e5d
+  subdirs:
+  - Cabal
 - hpack-0.28.2
 - http-api-data-0.3.8.1@rev:0
```

### For NixOS

You may be able to directly use code I wrote for `static-haskell-nix`: https://github.com/nh2/static-haskell-nix/blob/ef283274ce193f713082591dd462f4bd3fb4dd1f/survey/default.nix#L96

[Build instructions here](https://github.com/nh2/static-haskell-nix/tree/ef283274ce193f713082591dd462f4bd3fb4dd1f#building-arbitrary-packages).

If you don't want to build a static version of stack, you can probably also just use

```
stack = useFixedCabal super.stack;
```

with `useFixedCabal` coming from [here](https://github.com/nh2/static-haskell-nix/blob/ef283274ce193f713082591dd462f4bd3fb4dd1f/survey/default.nix#L44-L64).

---

Hope that helps!
