From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS "auto-update" feature
Date: Mon, 13 Apr 2015 22:40:19 +0000
Message-ID: <7369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7369
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could see some people wanting their NixOS instance to automatically run `nixos-rebuild switch --upgrade` on some schedule. Doing the obvious thing (creating a systemd job that runs periodically and runs that command) fails because you can't sensibly run `nixos-rebuild` inside a systemd job (see #6662).

Is there a nice way to get this behavior? The idea is that given a fixed configuration and a channel, you don't want to have to worry about keeping yourself up to date with patch releases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7369
