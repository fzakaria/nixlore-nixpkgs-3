From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix builder dies with SIGSEGV when installing multiple targets
Date: Mon, 14 Apr 2014 00:06:00 +0000
Message-ID: <2245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2245
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have around 30 packages installed.  Yesterday I decided to wipe `/nix` and seen if I could "reproduce" the same build environment by re-installing that package set.

What I noticed is that the builder process would die with SIGSEGV after installing a few of the modules.  Restarting the build process with the same command-line arguments would let it continue from where it had left off.

Here's all that I see in the output when this happens:

```
builder for `/nix/store/g9ldy8sc75qz67fnpdwq9kpm3vrrc3gv-haskell-lambdabot-ghc7.6.3-4.3.0.1.drv' failed with exit code 11
```

This same error happened 3 times before I was able to get all of my packages installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2245
