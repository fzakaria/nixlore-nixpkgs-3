From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity: drop support for stable versions
Date: Tue, 03 May 2016 14:38:52 +0000
Message-ID: <15190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15190
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible to responsibly support older versions when we have to rely on
third parties for code & hashes.

Case in point: the current "stable" 4.4 variants fail to build, I tried updating
it but then would have to rely on code provided by third parties for validation.

nixpkgs already provides the tools necessary to build grsecurity kernels against
any version the user may wish; I think those who need to run grsecurity stable
should pay for the patch and pay for the electricity required to build the
packages.

There is also the question of whether it is at all sane to claim to support n
versions when we build m variants, for m \times n packages. I certainly cannot
and will not build and test all of those, and given that these packages have been
outdated for a while, it seems nobody else is really willing to either, which
further supports removal.

cc @thoughtpolice @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15190
base-commit: 5ca86940954588d0164c1e7339a281c58551bdc8
