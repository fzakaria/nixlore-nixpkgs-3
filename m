From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing oraclejdk is worse than on Debian
Date: Wed, 16 Mar 2016 23:17:32 +0000
Message-ID: <13978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13978
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I believe the objective is to be better than Debian, I am filing this as a bug. 

```
***
Unfortunately, we may not download file jdk-8u65-linux-x64.tar.gz automatically.
Please, go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html, download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-8u65-linux-x64.tar.gz
or
  nix-prefetch-url --type sha256 file://path/to/jdk-8u65-linux-x64.tar.gz

***
```

In Debian there is some flag you can set to automatically accept the agreement, which is used by all other configuration management solutions. A comparable solution should also be present in Nix. 

One such a solution would be adding an additional package named `oracle_yes_I_agree_to_the_terms` or something which is similar to what Debian is doing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13978
