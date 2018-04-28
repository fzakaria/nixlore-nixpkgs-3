From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] KDE: Add KMyMoney
Date: Sat, 28 Apr 2018 10:52:43 +0000
Message-ID: <39647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39647
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [KMyMoney](https://kmymoney.org/), a finance manager for KDE plus a few required dependencies.

I ran the upstream test suite as well as the following manual tests:

  * Basic startup
  * Completing the wizard
  * Add some test transactions
  * GPG encryption
  * Generation of charts and reports
  * Rough check whether OFX integration lists supported financial institutions.
  * Small check of AqBanking implementation, whether accounts and users can be configured, but didn't test actual connectivity with a financial institution.
  * Check of Weboob integration with a test PayPal backend, however also just with a dummy account and without actually connecting to PayPal.

I also added @7c6f434c to the reviewers, because he's the maintainer of `mpir` where I had to enable C++ support (see 6134887bef5357ccda4d81aef78182217df4c3ed for details).

Note that I didn't add myself as a maintainer because I'm not personally using KMyMoney but just packaged it for someone else. I hope this is useful for other people, so that maybe someday™ there will be a proper maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39647
base-commit: df8d21623f56e4040d664608cd60ef464a20ae59
