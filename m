From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "setup.sh introduce isELFExec, isELFDyn"
Date: Wed, 18 Sep 2019 16:27:18 +0000
Message-ID: <69028.c532762026@nixpkgs.nixlore.dev>
In-Reply-To: <69028@nixpkgs.nixlore.dev>
References: <69028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69028#issuecomment-532762026
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthewbauer I think they're accurate. PIE's have `e_type` `ET_DYN`?

Yes, ET_DYN is used apparently because it is relocatable:

https://stackoverflow.com/questions/34519521/why-does-gcc-create-a-shared-object-instead-of-an-executable-binary-according-to/34522357#34522357

It doesn't seem like there's a universal way to tell whether something is an ELF executable. Only heuristics, like "is the executable bit set", "is ET_EXEC in the header", and "does it have an interpreter". If all of those are true, it is almost certainly an executable, but plenty of executables have only one or two of those. Best to make custom functions for each use case.
