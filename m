From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre is broken -- apparently a change in qt5 hooks.
Date: Fri, 02 Jun 2017 22:01:38 +0000
Message-ID: <26335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26335
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building calibre on master (53835c93cb4bc1c6228ee04d6788398a8ab36ab4) fails with

```
checking for references to /tmp/nix-build-calibre-2.84.0.drv-0 in /nix/store/5qzsn5b4f473z0pjmlfm9aaay5gi81j5-calibre-2.84.0...
RPATH of binary /nix/store/5qzsn5b4f473z0pjmlfm9aaay5gi81j5-calibre-2.84.0/lib/calibre/calibre/plugins/pictureflow.so contains a forbidden reference to /tmp/nix-build-calibre-2.84.0.drv-0
builder for ‘/nix/store/6cajk06bb2d2ilg0b5rsrjsbfvnrljkf-calibre-2.84.0.drv’ failed with exit code 1
```

libraries indeed have a reference to `/tmp/nix-build-calibre-2.84.0.drv-0/__nix_qt5__/lib`... The name says it all, the fault is ours, not upstream ;-).

### Steps to reproduce

Build calibre

/cc @peterhoeg @ttuegel, any idea here ? Seems fairly complex...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26335
