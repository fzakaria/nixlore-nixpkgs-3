From: "sometimes-i-send-pull-requests" <sometimes-i-send-pull-requests@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Sat, 07 Oct 2017 20:23:20 +0000
Message-ID: <28282.c334963382@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334963382
X-GitHub-Login: sometimes-i-send-pull-requests
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that investigation, @larkery! I tried to do a bisection to find the offending commit. I narrowed the range down to:

* Known good: 80a0c5c2fe0f79bf3e0f77c3d09cf545b5f54d9f
* Known bad: ba68231273bea4cba01413fd2a0e56d68db9234c

This is a range of 278 revisions. Unfortunately I'm having trouble bisecting much further; in the middle of that range I get build errors or hangs, which I can't conclusively say do or do not have the autofs problem.

Here is GitHub's comparison between the commits: 80a0c5c2fe0f79bf3e0f77c3d09cf545b5f54d9f...ba68231273bea4cba01413fd2a0e56d68db9234c
