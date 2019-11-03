From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `signal-cli daemon` not supported
Date: Sun, 03 Nov 2019 19:21:27 +0000
Message-ID: <72737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72737
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`signal-cli -u <user> daemon` fails on 19.09 and 2019-11-03's unstable with the following error:
```
Missing native library dependency for dbus service: no unix-java in java.library.path
```
**To Reproduce**:
1. Install `signal-cli` from `nixos-19.09` or `nixos-unstable`.
2. Register a user.
3. Invoke `signal-cli -u +19738002144`.

This blocks https://github.com/NixOS/nixpkgs/issues/62102.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72737
