From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: versionAtLeast chokes on nix version "2.3pre..."
Date: Sat, 07 Dec 2019 11:33:26 +0000
Message-ID: <75149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75149
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The function `lib.versionAtLeast` does not handle the nix versioning scheme

**To Reproduce**
``` nix
/tmp/tmp.uRTMYxJaOR$ nix repl
Welcome to Nix version 2.3. Type :? for help.
nix-repl> :l <nixpkgs>
Added 10847 variables.
nix-repl> # is my nix version at least 2.2?
nix-repl> lib.versionAtLeast nix.version "2.2"
true
nix-repl> # is my nix vesion at least 2.3?
nix-repl> lib.versionAtLeast nix.version "2.3" 
true
nix-repl> nix.version
"2.3"
nix-repl> nixUnstable.version
"2.3pre6895_84de821"
nix-repl> # is the unstable version at least 2.3?
nix-repl> lib.versionAtLeast nixUnstable.version "2.3"
false
```
**Expected behavior**

`lib.versionAtLeast "2.3pre6895_84de821" "2.3"` should return `true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75149
