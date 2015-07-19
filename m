From: "mk0x9" <mk0x9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpd on darwin
Date: Sun, 19 Jul 2015 15:12:02 +0000
Message-ID: <8891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8891
X-GitHub-Login: mk0x9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[libjack2](https://hydra.nixos.org/job/nixpkgs/trunk/libjack2.x86_64-darwin) and [libpulseaudio](https://hydra.nixos.org/job/nixpkgs/trunk/libpulseaudio.x86_64-darwin) doesn't build on darwin at this moment.

Also there happens [something nasty](https://github.com/NixOS/nixpkgs/issues/8880#issuecomment-122641080) with exceptions and boost headers (mpd builds with exceptions disabled by default but somehow boost headers ignore that). So I've enabled exceptions back, anyway if something will be thrown process will abort.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8891
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
