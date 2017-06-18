From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nsd: Send stderr to /dev/null
Date: Sun, 18 Jun 2017 12:41:41 +0000
Message-ID: <26697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26697
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nsd by default logs _both_ to syslog and to standard error which results
in all the messages ending up in the journal twice, the ones from stderr
with an ugly timestamp sticked in front of them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26697
base-commit: 08d25152b85fb24f7b5b85efe25d6be4deb12227
