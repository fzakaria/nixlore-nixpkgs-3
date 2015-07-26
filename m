From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: build fails for apple core services framework
Date: Sun, 26 Jul 2015 14:09:39 +0000
Message-ID: <9002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9002
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm trying to build the `hakyll` haskell package, which has `fsnotify` as a dependency, which has a bunch of apple frameworks as dependencies.
```
$ nix-shell --dry-run '<nixpkgs>' -A haskell-ng.packages.ghc7101.fsnotify
these derivations will be built:
  /nix/store/9k8532id7k24nv0ql1gn5qkrk5p3llgi-CF-855.17.drv
  /nix/store/6vkyxzqqa0idldakvnfr6kp44jzhp3lc-apple-framework-CFNetwork.drv
  /nix/store/cmbbibd256fi4z663zbwfxxjj47dl5a3-apple-framework-IOKit.drv
  /nix/store/ds4ycc9hffbx3bn285lyaka0v0xznka7-apple-framework-NetFS.drv
  /nix/store/l71cq3yiajh2153qnw414ypl978a713k-apple-framework-Security.drv
  /nix/store/rkmr0xhzzp4fxa5iml10qvjw8yairfa0-apple-framework-DiskArbitration.drv
  /nix/store/x6wzjrjs3dwwqk26npjkqkjqj0rcqg4m-apple-framework-CoreAudio.drv
  /nix/store/xiscggk50vrp2n45y16dqihnvyhjsd9b-apple-framework-ServiceManagement.drv
  /nix/store/svlq48jnl0glk88djk920mn0r91wrzn2-apple-framework-CoreServices.drv
  /nix/store/lglnfgkkvr7zsyvjfn30rfdgv0j0qg8g-haskell-hfsevents-0.1.5.drv
```
And when I try to build them,
```
nix-shell '<nixpkgs>' -A haskell-ng.packages.ghc7101.fsnotify
```
I get a bunch of build output, which looks fine, but then at the bottom:
```
[....]
cp CF-Objects/normal/CoreFoundation_normal /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks/CoreFoundation.framework/V
ersions/A/CoreFoundation
dsymutil /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation -o /nix/s
tore/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks/CoreFoundation.framework.dSYM
chmod -R a-w,a+rX /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks/CoreFoundation.framework
chmod -R u+w /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks
install_name_tool -id /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation /ni
x/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
Installing done.  The framework is in /nix/store/9h4ir7w1k5f3qwg979cnvrl32isjf4kw-CF-855.17/System/Library/Frameworks
cp: cannot stat '/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAttributedString.h': No such file or directory
builder for ‘/nix/store/9k8532id7k24nv0ql1gn5qkrk5p3llgi-CF-855.17.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/svlq48jnl0glk88djk920mn0r91wrzn2-apple-framework-CoreServices.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lglnfgkkvr7zsyvjfn30rfdgv0j0qg8g-haskell-hfsevents-0.1.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/lglnfgkkvr7zsyvjfn30rfdgv0j0qg8g-haskell-hfsevents-0.1.5.drv’ failed
/Users/mjhoy/.nix-profile/bin/nix-shell: failed to build all dependencies
```
The culprit seems to be:
```
cp: cannot stat '/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAttributedString.h': No such file or directory
```
Any help appreciated! I'm on 10.9.5.
Mike

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9002
