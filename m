From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Mon, 18 Jan 2016 21:14:39 +0000
Message-ID: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It not affect queue stuff in /var/lib/postix/queue, but allow
`sendmail` wrapper to read /var/lib/postix/conf, fixing
`sendmail: fatal: open /etc/postfix/main.cf: Permission denied`
(/etc/postfix is symlink to /var/lib/postix/conf)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12459
base-commit: da53f27a17574a0c00c8a0bab676f44f1fcef5b4
