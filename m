From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rspamd's sytemd unit has invalid RuntimeDirectory setting
Date: Thu, 21 Jul 2016 09:43:34 +0000
Message-ID: <17144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17144
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The systemd unit for rspamd specifies
`RuntimeDirectory = /var/lib/rspamd`

However, the documentation of `RuntimeDirectory` clearly states that
1) All runtime directories need to be in /run
2) Only relative paths are accepted

This prevents the rspamd daemon from working correctly
### Steps to reproduce

Enable
`services.rspamd.enable = true;`
Check the created systemd file
## Technical details
- System: NixOS 16.03.1093.368214c (Emu)
- Nix version:  1.11.2
- Nixpkgs version: 16.03.1093.368214c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17144
