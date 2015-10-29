From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: package(s) fail trying to move to /share/man/man
Date: Thu, 29 Oct 2015 08:13:53 +0000
Message-ID: <10691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10691
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Nix tries to compile a package from source, most builds fail ending in this:

```
moving /nix/store/gqqv3rcsk0sgbxpcw451d4giav31wqc4-MacOS_SDK-10.9/share/man to /share/man
mv: cannot move '/nix/store/gqqv3rcsk0sgbxpcw451d4giav31wqc4-MacOS_SDK-10.9/share/man' to '/share/man/man': Directory not empty
```

This is on Mac OS X, both with a fresh regular install, and when trying to update to a git pull.

I can create and write-enable `/share/man`, and things will work for one package, but then fail with the next because `/share/man/man` will exist already.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10691
