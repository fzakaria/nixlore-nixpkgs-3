From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not add additional cross Systems via overlays
Date: Tue, 30 Jul 2019 04:05:23 +0000
Message-ID: <65589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65589
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to inject an additional crossSystem as an overlay, this however fails as the parse logic doesn't allow for it.

**To Reproduce**
Use some overlay like:
```
    (self: super: super.lib.recursiveUpdate super {
        lib.systems.examples = {
            # Ghcjs
            ghcjs = {
                config = "js-unknown-none-ghcjs";
                platform = {};
            };
        };
        # gcc = if self.targetPlatform.isGhcjs then null else super.gcc;
        lib.systems.parse = with self.lib.systems.parse; {
            cpuTypes.js = cpuTypes.wasm32 // { name = "js"; family = "js"; };
            kernels.ghcjs = kernels.none // { name = "ghcjs"; };
        };
        lib.systems.inspect.patterns = with self.lib.systems.parse; {
            isJavaScript = { cpu = cpuTypes.js; };
            isGhcjs      = { kernel = kernels.ghcjs; };
        };
    })
```
try something like
```
import <nixpkgs> { overlays = [ ./crossSystemOverlay.nix ]; crossSystem = { config = "js-unknown-none-ghcjs"; }; }
```
this will fail with something like:
```
while evaluating 'getCpu' at /nix/store/941raxva24g7wpc3xaqizz2mbzb6bxkm-nixpkgs-19.03pre160749.3a393eecafb/nixpkgs/lib/systems/parse.nix:307:17, called from /nix/store/941raxva24g7wpc3xaqizz2mbzb6bxkm-nixpkgs-19.03pre160749.3a393eecafb/nixpkgs/lib/systems/parse.nix:313:13:
Unknown CPU type: js
```
**Expected behavior**
Be able to customize crossSystems (add additional ones via overlays).

---

One might also want to override `mkSkeletonFromList` to allow for `js-unknown-ghcjs`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65589
