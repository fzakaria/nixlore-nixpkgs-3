From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PowerDNS builds broken
Date: Wed, 28 Aug 2019 04:51:49 +0000
Message-ID: <67601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67601
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found powerdns builds are currently broken in unstable, due to a test failure. Bisecting shows c18167cd9eb7cda09070a5d0fd8a6d42a2c46c48 to be the culprit.

Changing it to use `openssl_1_0_2` again would be the obvious fix, but powerdns has apparently had OpenSSL 1.1.0 compatibility since 2016, so it appears something else is going on here. Any ideas @mic92 @disassembler?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67601
