From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use nix-env from a user account
Date: Sun, 11 Jan 2015 19:10:06 +0000
Message-ID: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of this is with `mutableUsers = false`:

The following error is thrown:

```
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
```

It works, once I manually set

```
export NIX_REMOTE=daemon
```

So this probably needs to be set somewhere.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5713
