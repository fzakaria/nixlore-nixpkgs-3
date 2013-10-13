From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/graphite: carbon, use syslog for logging
Date: Sun, 13 Oct 2013 21:21:18 +0000
Message-ID: <1073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1073
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Twisted provides option to log with syslog (it has nothing to do with syslogd and systemd supports syslog logging), this enables nicer logging. Imagine what happens in a case of exception. If logs are written to stdout,traceback won't be merged thus giving ugly logs.
This commit fixes that. This is also one of the official ways of starting carbon, so no worries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1073
base-commit: 903c5d4df9b8175e70b4ad3d74525b09626f5b7d
