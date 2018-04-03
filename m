From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "git: 2.16.3 -> 2.17.0"
Date: Tue, 03 Apr 2018 12:56:00 +0000
Message-ID: <38387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38387
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#38354

Apologies, folks!

2.17.0 changes some things regarding its perl usage:

* $out/lib/perl5 is no longer populated, particularly $out/lib/perl5/site_perl
* We may want to set `NO_PERL_CPAN_FALLBACKS`, see [2.17.0 release notes](https://github.com/git/git/blob/master/Documentation/RelNotes/2.17.0.txt)

My usage only encountered minor strangeness but until this is revisited and vetted to be handled properly I think it should be reverted.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38387
base-commit: fd1b47a47c9406fe54cc56935a57fb1bd04f9ce9
