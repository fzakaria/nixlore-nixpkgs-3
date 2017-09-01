From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] A Collection of new python packages
Date: Fri, 01 Sep 2017 18:20:13 +0000
Message-ID: <28861.c326650618@nixpkgs.nixlore.dev>
In-Reply-To: <28861@nixpkgs.nixlore.dev>
References: <28861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28861#issuecomment-326650618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tips regarding failing python tests:

- You can skip selected non-working tests using: `py.test -k 'not function_name and not other_function'`.
- A common error in python tests is non-unicode locales, can be fixed by including `glibcLocales` in `buildInputs` and exporting `LC_ALL=en_US.utf-8`: example https://github.com/NixOS/nixpkgs/commit/4a6295e6fbcfc0e13db74960b3f39b10c1335f67
- if a test tries to access `$HOME`, you can workaround by using `export HOME=$(mktemp -d)` before running tests.
