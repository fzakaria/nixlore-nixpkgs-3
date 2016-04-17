From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad doc output
Date: Sun, 17 Apr 2016 19:12:51 +0000
Message-ID: <14782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14782
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that many packages do not have their separate subdirectory in the doc output.
For example:

```
nix-build -A pcre.doc
ls result-doc/share/doc
```

Files are in there directly, instead it should have been `result-doc/share/doc/pcre`, otherwise buildEnv of doc outputs would be a mess.

This is also the reason why the printing test is failing, it doesn't find the files where they are expected to be.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14782
