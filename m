From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sh: fix tests on Python 3.7
Date: Fri, 21 Dec 2018 19:01:16 +0000
Message-ID: <52607.c449471379@nixpkgs.nixlore.dev>
In-Reply-To: <52607@nixpkgs.nixlore.dev>
References: <52607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52607#issuecomment-449471379
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the test uses `/usr/bin/env python`, which isn't available in the build sandbox. On versions of Python older than 3.7, this test was skipped because a UTF-8 locale was not configured, but Python 3.7 changed so that it uses UTF-8 even if the system does not have a UTF-8 locale configured. This causes the test to run and fail.

I patched the interpreter path in the test and enabled UTF-8 support, so the test is not skipped for any Python version. I also added `lsof` as a `checkInput`, which allows another test to run.
