From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mdadm: allow sending mail when using opensmtpd
Date: Thu, 29 Mar 2018 19:27:47 +0000
Message-ID: <38067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38067
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opensmtpd` does not require the setuid bit for its `sendmail`. This works around it by wrapping the called `sendmail` so that the wrapper falls back on either the setuid `sendmail` or the non-setuid `sendmail` depending on what's available.

I don't know whether that's something that happens often, but maybe it'd make sense to generate a linkfarm to both `current-system/sw/bin` and `wrappers/bin`, for when an absolute path is requested?

Tested on 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38067
base-commit: cef9812b934d0d8de64d6e547a3385af9fe9ef9f
