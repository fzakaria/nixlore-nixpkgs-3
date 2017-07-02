From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpd service: Start when needed and harden
Date: Sun, 02 Jul 2017 17:29:22 +0000
Message-ID: <27055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27055
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

By using a systemd socket it is possible to start MPD only when it's needed similar to the OpenSSH daemon config option `startWhenNeeded`.

Additionally, upstream provides a hardened systemd service file which I've integrated here. This also fixes two error messages from MPD regarding real-time priority and Avahi.

###### Things done

- [x] Tested using sandboxing
- [x]  Built on NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27055
base-commit: e7ab7798f124a369530b73cff148a5f79ea49efa
