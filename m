From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `/etc/resolv.conf` generation broken in systemd containers
Date: Mon, 02 May 2016 14:19:46 +0000
Message-ID: <15164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15164
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`resolvconf` is generating an invalid `/etc/resolv.conf` file for systemd containers. It contains nameservers that do not exist.
### Workaround

Copy the host's `/etc/resolv.conf` into the container.
### Technical details
- Nixpkgs version: 8a1ccb5f7093702afd6ed135539222683bc4d09d (but also much earlier, including NixOS 16.03)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15164
