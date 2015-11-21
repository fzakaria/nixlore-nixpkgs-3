From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd Capabilities issue
Date: Sat, 21 Nov 2015 13:07:11 +0000
Message-ID: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i want to start Transmission on port 80 and it runs as unprivileged user, so i added _CAP_NET_BIND_SERVICE_ capabilitie like in the [diod module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/diod.nix#L156) (there it works btw.)

here is my branch: https://github.com/davidak/nixpkgs/commit/1a9e6adcd9958faada7938661a5423ddc631ad05

the line in the systemd service definition looks the same.

but i get this error:
`systemd[1]: [/nix/store/yw21nmpzwzsvqjs6b7rmg75jddzihi0k-unit-transmission.service/transmission.service:12] Failed to parse capabilities, ignoring: cap_net_bind_service+=ep`

which is defined here: https://github.com/systemd/systemd/blob/master/src/core/load-fragment.c#L966

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11184
