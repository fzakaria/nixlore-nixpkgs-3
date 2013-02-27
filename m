From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transmission: bump from 2.52 to 2.60
Date: Wed, 27 Feb 2013 12:47:07 +0000
Message-ID: <341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.60 is the newest of the gtk2-compatible versions. (Transmission >=
2.61 requires gtk3.)
- Add inotify as input to not have transmission-daemon poll the torrent
  auto-load directory.
- Add file as input to fix a small build time issue (non-fatal).
- Remove unneeded gtk configure flags (support is auto-detected).
- icon-theme.cache is only generated when building with gtk, so use
  rm -f to not error out when building without gtk.
- Use gtk ? null instead of gtkClient flag because it is simpler.

Build and runtime tested with and without gtk support.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341
base-commit: ad76386ff7d4664155ba2f72c57395060f6c0e7c
