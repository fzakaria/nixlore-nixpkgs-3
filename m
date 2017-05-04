From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Subsonic service requires manual db deletion
Date: Thu, 04 May 2017 16:54:57 +0000
Message-ID: <25503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25503
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When enabling `services.subsonic.enable = true;` in `configuration.nix`. The service does not turn on properly. Instead, we get a 503 on `localhost:4040`, with jetty reporting an unavailable service.

This can be fixed by
```bash
sudo systemctl stop subsonic
sudo su
rm -rf /var/lib/subsonic/db
exit
sudo systemctl start subsonic
```
Subsonic will make a new db. And it will now work fine.

### Steps to reproduce
Add `services.subsonic.enable = true;` to `configuration.nix`. Ensure its running with `sudo systemctl start subsonic`. Open `localhost:4040` in your browser. Observe subsonic is not running.


## Technical details

* System: 17.03.873.0c041520c3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.873.0c041520c3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25503
