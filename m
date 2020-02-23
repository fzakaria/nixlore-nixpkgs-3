From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ETags are wrong when serving files from the Nix store with nginx
Date: Sun, 23 Feb 2020 01:05:19 +0000
Message-ID: <80851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80851
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
#48337 doesn't seem to have properly fixed the bug; the ETag appears to be shared between all files of the same derivation.

**To reproduce**
```
emily@renko ~> curl -sI https://mew.build/ | grep etag
etag: "iqhlq2b7rmki16cgyf1ll2wiimb6fk6x"
emily@renko ~> curl -sI https://mew.build/notes.html | grep etag
etag: "iqhlq2b7rmki16cgyf1ll2wiimb6fk6x"
```
**Expected behaviour**
Distinct ETags for distinct paths.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80851
