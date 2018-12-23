From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix unprivileged sandbox build
Date: Sun, 23 Dec 2018 09:50:44 +0000
Message-ID: <52672.c449625510@nixpkgs.nixlore.dev>
In-Reply-To: <52672@nixpkgs.nixlore.dev>
References: <52672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52672#issuecomment-449625510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the test list. Now it is only 5 out of 600 tests for coreutils that are disabled and are all related to `chgrp`, where the problem is that only one of the two groups in the sandbox are usable by the build user and 3 tests in gnulib, also related to ownership. If we would ever have a problem with those very basic commands, where are likely to catch this in other packages/nixos tests.

Does this sound acceptable?
