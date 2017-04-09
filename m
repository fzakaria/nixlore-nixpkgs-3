From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nzbget config WebDir contains garbage collectable path
Date: Sun, 09 Apr 2017 15:45:32 +0000
Message-ID: <24769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24769
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Ran garbage collection this morning. Later I noticed that the nzbget webinterface only returns a 404 error.
nzbget.conf contains
`WebDir=/nix/store/aj6qgqyxaw2ggb31fi37shackxipzsxh-nzbget-17.0-r1686/share/nzbget/webui`
which no longer exists (and apparently is from an old version)


### Steps to reproduce
* enable nzbget service
* wait until new version is available
* update system
* garbage collect
* try to access nzbget webinterface


### notes
This can probably fixed by extending the preStart script at (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nzbget.nix#L59) to configure a fallback.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24769
