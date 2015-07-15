From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen: fixes (authored by michalpalka)
Date: Wed, 15 Jul 2015 10:27:05 +0000
Message-ID: <8833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8833
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xen required a few changes in order to be usable:
- Include xenfs module in initrd as loading it in the activation
  script was failing.
- Include /etc/default/xendomains, which is needed by
  xen-domains service.
- Create /var/log/xen and /var/lib/xen directories in
  the xen-store service, which are needed by the xl command.
  The directories could be created by any other script as long as
  they are guaranteed to exist before xl is called.
- Fix a reference to /bin/ls in the xendomains script.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8833
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
