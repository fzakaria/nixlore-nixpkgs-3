From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: riot-web and riot-desktop are phoning home
Date: Mon, 17 Feb 2020 14:37:21 +0000
Message-ID: <80358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80358
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `riot-web` and `riot-desktop` packages are reaching matrix.org's homeserver (and integration server?) when starting for the first time, creating a temporary guest account on that server.

This is bad for privacy and even seems to make the app unable to start when this particular server is unavailable (https://github.com/NixOS/nixpkgs/issues/76976).

We should probably ship a custom configuration that prevents this by default.

CC package maintainers: @bachp @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80358
