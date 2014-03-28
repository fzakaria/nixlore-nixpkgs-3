From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add rakudo & rakudo-star
Date: Fri, 28 Mar 2014 23:47:18 +0000
Message-ID: <2054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2054
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Recreated from #2026 because of an error on my part.)

---

This adds the Rakudo Perl 6 implementations, which come in two forms: Rakudo and Rakudo Star. 'Rakudo' is the mainline version (released monthly), while 'Star' is more of an ongoing RC for users that lags behind a bit.

They are both built from the same expression since there is essentially little difference.

Note that Rakudo comes with multiple backends, and as many as possible are enabled for both versions. Right now, there is Parrot, MoarVM, and the JVM. The JVM backend is the default for the perl6 executable, because while it has a slow startup time, it is the fastest overall backend post warmup (4x-40x faster) and the most compliant with the Perl 6 specification.

Right now, this package uses functionality in the source repositories to download Parrot/MoarVM (via git) and use them in the build system. Ideally, parrot and moarvm would be their own expressions upon which this one can depend, but the current solution works easier for now and ensures good compatibility as the projects move forward.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2054
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
