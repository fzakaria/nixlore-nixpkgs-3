From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Samba: Fixed "syncPasswordsByPam".
Date: Sat, 07 Mar 2015 18:08:26 +0000
Message-ID: <6699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6699
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba uses "yes" and "no" for boolean configuration flags.

On my system, the previous version resulted in `/etc/samba/smb.conf` with `pam password change =` (empty), and this resulted in errors when I attempted to connect to the server with `smbclient`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6699
base-commit: 79d7605311b8a6fb2ea66b279c3f658e9374bdb4
