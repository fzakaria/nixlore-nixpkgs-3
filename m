From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM logs to /var/log rather than journal
Date: Sun, 28 May 2017 09:05:49 +0000
Message-ID: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using lightdm, the X server log goes to `/var/log/X.0.log` and `/var/log/x-0.log` (the former is with timestamps, the latter without) and the display manager log goes to `/var/log/lightdm.log`. All of this should instead go to the journal. This seems to be hard-coded behaviour in lightdm ([X server](https://bazaar.launchpad.net/~lightdm-team/lightdm/trunk/view/head:/src/x-server-local.c#L469), [lightdm](https://bazaar.launchpad.net/~lightdm-team/lightdm/trunk/view/head:/src/lightdm.c#L112)). This makes debugging errors more difficult and inconsistent with other display managers.


### Steps to reproduce

Enable and start lightdm.


## Technical details
- System: 17.03.1203.58e227052d (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1203.58e227052d"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26172
