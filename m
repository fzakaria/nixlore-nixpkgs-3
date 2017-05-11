From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: add setupHook for deterministic build of .pyc in dependents
Date: Thu, 11 May 2017 15:49:58 +0000
Message-ID: <25707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25707
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Python interpreters are patched so they can build .pyc bytecode free of certain indeterminism.
When building Python packages we currently set
```
  # Determinism: The interpreter is patched to write null timestamps when compiling python files.
  # This way python doesn't try to update them when we freeze timestamps in nix store.
  DETERMINISTIC_BUILD=1;
  # Determinism: We fix the hashes of str, bytes and datetime objects.
  PYTHONHASHSEED = 0;
```
Instead of keeping it just in this function, I propose that we move this to the `setupHook` of the interpreters. 


cc @domenkozar @Mic92 @abbradar @bennofs @lsix and whoever I forgot to whom this may be relevant.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25707
