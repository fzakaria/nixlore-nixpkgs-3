From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailutils: use system-sendmail instead of sendmailPath
Date: Wed, 16 Jan 2019 12:31:50 +0000
Message-ID: <54049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54049
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system-sendmail allows all sendmail's to be auto-detected, including on
non-NixOS systems. This is, to me, a better UX than having to manually
override the sendmailPath argument.

In exchange, it is a breach of retro-compatibility. Given right now I
can't see any uses for sendmailPath other than what is supported by
system-sendmail, I didn't keep it, but it'd be possible to allow
sendmailPath to override the choice of sendmail from system-sendmail.

Fixes https://github.com/NixOS/nixpkgs/issues/40871

Built on NixOS.

cc @orivej @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54049
base-commit: a59a9a7e603f1aa3a1d499dfbc58a6712a244c6c
