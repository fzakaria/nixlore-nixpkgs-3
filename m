From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add 'localRecipients' config option for Postfix
Date: Thu, 18 Jul 2019 17:17:55 +0000
Message-ID: <65034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65034
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new option services.postfix.localRecipients allows
configuring the postfix option 'local_recipient_maps'. When
set to a list of user names (or patterns), that map
effectively replaces the lookup in the system's user
database that's used by default to determine which local
users are valid.

This option is useful to explicitly set local users that are
allowed to receive e-mail from the outside world. For local
injection i.e. via the 'sendmail' command this option has no
effect.

(cherry picked from commit 59bacaca3d61d2fe19ea22fa18e493ec7413743e)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65034
base-commit: 77295b0bd26555c39a1ba9c1da72dbdb651fd280
