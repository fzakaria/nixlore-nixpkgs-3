From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lein repl fails
Date: Thu, 13 Jul 2017 03:57:31 +0000
Message-ID: <27349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27349
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`lein repl` (using Clojure's Leiningen package manager to start a REPL) fails with a "cannot allocate memory" error, even though plenty of memory is free.

### Steps to reproduce

```zsh
[~/code/mine/clojure]traveller@nivian $ nix-shell -p leiningen

[nix-shell:~/code/mine/clojure]$ lein repl
#
# There is insufficient memory for the Java Runtime Environment to continue.
# Native memory allocation (malloc) failed to allocate 32744 bytes for ChunkPool::allocate
# An error report file with more information is saved as:
# /home/traveller/code/mine/clojure/hs_err_pid28042.log
#
# Can't open file to dump replay data. Error: Cannot allocate memory
```

This creates a file with more error info, which [I've posted here](https://gist.github.com/seagreen/47c41c080ea4037ea0faae10dcccfc3b).

## Technical details

* System: NixOS 17.09.git.0afb6d7 (Hummingbird)
* Sandboxing enabled: false
* `lein --version`: Leiningen 2.7.1 on Java 1.8.0_131 OpenJDK 64-Bit Server VM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27349
