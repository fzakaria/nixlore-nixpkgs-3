From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Tue, 05 Jul 2016 00:08:21 +0000
Message-ID: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one took way too long to implement. But finally got it working.

Adds options for tcp streaming and avahi zeroconf support (so that the
server can be easily found by clients).
There is also an option to allow anonymous clients to stream to the
server (by default pulseaudio uses a cookie mechanism, see manpage).

Tested the implementation by looking at the generated pulse config.
Tested the semantics by trying out the streaming with two laptops and various configurations.

cc @aszlig: this came out of the all-nighter from late 2015 and a bit (way too much) work over the last days

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16713
base-commit: fa03b541b2e6cd62761f1e9778654de99b0d4ec6
