From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Mon, 14 Aug 2017 07:49:02 +0000
Message-ID: <28252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modify the mpd service to allow configuring the playlist directory separately.

Tested on NixOS with sandboxing.

The removed line in `preStart` will be a no-op for existing systems. Since they won't have the new `playlistDirectory`, and the old `playlistDirectory` is underneath the old `dataDir`.

I removed that line since it seemed inappropriate to modify user and owner in the `playlistDirectory`, which might be outside of mpd's data directory.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28252
base-commit: cb2f2aa563a5be0eca70d3a16a9351a7d419438f
