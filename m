From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 06 Aug 2018 03:29:09 +0000
Message-ID: <38698.c410578952@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-410578952
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on this, sorry for all the delays all. If it's any consolation, this has been running quite stable for me. :)

I've updated the release notes, issues like #22653 and #38469 should be fixed now (thanks to @basvandijk), and there is a beta of PostgreSQL 11 now available[1]. I'd like to actually get this done this week. Remaining things:

  - Finish manual (particularly backup/restore/upgrade cycle)
  - Finish migrating tests.

I expect this will probably take another few hours of focused work but I plan on landing this before the 18.09 branch.

---

[1] I am currently using this primarily to explore integration of LLVM/JIT support into the Postgres 11 betas, to get a jump on this feature, since it's tricky to support correctly. It's quite possible that I will *remove* the top-level attributes for postgres 11 before merging this, so people don't get any funny ideas, but in the mean time the support will be there and worked out, hopefully.
