From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enforce no ":" in "hashedPassword" (perhaps a check)
Date: Mon, 28 Dec 2015 22:11:07 +0000
Message-ID: <12008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12008
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS: 16.03pre73316.93d8671 (Emu)
Nix: 1.10

If you put a colon (:) in your hashedPassword entry, such as "Still not giving it away :P" (to show your config to your friend), forget about it, rebuild, you end up corrupting the /etc/shadow file, as apparently NixOS just sets the password field (second field, with field separator ":"), so you end up accumulating ":P"s in /etc/shadow. Now that is just your mistake having a laugh at you....

True story, took me some time to figure it out

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12008
