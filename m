From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Fri, 21 Apr 2017 08:21:48 +0000
Message-ID: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This and similar PRs like https://github.com/NixOS/nixpkgs/pull/29250 were NACKed all the time, because pulseaudio is a not really required layer over ALSA sound server (which already works out of box for usual scenarios). While it gives some benefits, it breaks some things (like JACK?) and gives latency overhead.
Desktop environment that depend on PA may implicitly enable it via service modules, in other cases user may manually enable PA if she uses software which doesn't work w/o PA or just use apulse proxy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25077
base-commit: 0e93069c7f40c98cc41de32335846fc5a6eb79f6
