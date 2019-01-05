From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darcs build failure after recent haskell update
Date: Sat, 05 Jan 2019 04:20:02 +0000
Message-ID: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bisect finds 11312448890631c90b793cce60765be9a65049ed as the culprit, so cc @peti

### Steps to reproduce

after the jailbreaking in https://github.com/jerith666/nixpkgs/tree/darcs-fixes / https://github.com/jerith666/nixpkgs/commit/f97acd9da6e9dc1fbf83bd48a25371357a2b8af6, the error I get is:
```
src/Darcs/Util/Tree.hs:420:11: error:
    • Could not deduce (Control.Monad.Fail.MonadFail m)
        arising from a do statement
        with the failable pattern ‘SubTree t''’
      from the context: Monad m
        bound by the type signature for:
                   partiallyUpdateTree :: forall (m :: * -> *).
                                          Monad m =>
                                          (TreeItem m -> m (TreeItem m))
                                          -> (AnchoredPath -> TreeItem m -> Bool)
                                          -> Tree m
                                          -> m (Tree m)
        at src/Darcs/Util/Tree.hs:(415,1)-(416,86)
      Possible fix:
        add (Control.Monad.Fail.MonadFail m) to the context of
          the type signature for:
            partiallyUpdateTree :: forall (m :: * -> *).
                                   Monad m =>
                                   (TreeItem m -> m (TreeItem m))
                                   -> (AnchoredPath -> TreeItem m -> Bool) -> Tree m -> m (Tree m)
    • In a stmt of a 'do' block:
        SubTree t'' <- fun . SubTree
                         $ t {items = items', treeHash = NoHash}
      In the expression:
        do items' <- M.fromList
                       <$> mapM (maybeupdate path) (listImmediate t)
           SubTree t'' <- fun . SubTree
                            $ t {items = items', treeHash = NoHash}
           return t''
      In an equation for ‘go’:
          go path t
            = do items' <- M.fromList
                             <$> mapM (maybeupdate path) (listImmediate t)
                 SubTree t'' <- fun . SubTree
                                  $ t {items = items', treeHash = NoHash}
                 return t''
    |
420 |           SubTree t'' <- fun . SubTree $ t { items = items'
    |           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 19.03.git.05eaa48 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53433
