From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 19:20:38 +0000
Message-ID: <66762.c522347869@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522347869
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I don't see the resulting size as "minimal". The size drop is 14% only.
Maybe move this to wiki? The `if`s are noncontroversial to merge.

Though I understand the intent. Looking into python store dir:
- it has IDLE build artifact (5.1 Mb). It really isn't needed for minimal image, right?
- tests are not stripped. `unittest/test` is 2.3Mb, `distutils/tests` is 1.2mb. There are lots of tests there (8.7Mb in total)
- <strike>why are there both `.py` and `.pyc` versions? Can `.py` be stripped (12 Mb)?</strike> No, for py3 it is no longer possible.
- even that it is build without `tk`, it still includes `tkinter` (2.5 Mb)
