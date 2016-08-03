From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Warn for conflict between synaptics and libinput
Date: Wed, 03 Aug 2016 06:32:43 +0000
Message-ID: <17470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17470
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Libinput is incompatible with synaptics as they conflict for the trackpads/touchpads.
###### Things done

Tested with both options enabled, the assert is fired :-).
Tested with one option enabled, no assert is fired :-D.

---

Libinput takes precedence over synaptics, so your synaptics config gets ignored.
This happened to me when updating my config, because gnome3 now enables libinput by default.
Enabled by lethalman in 4b8c31d981c0bf35c860bf44df04bcdbb5865685.

@lethalman It seems that libinput is required by gnome, right ? Maybe we should improve the error message, add an assert in gnome or warn that synaptics is deprecated ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17470
base-commit: 61a5c24209b66deaa6ebf6de5aa4dedbba89c597
