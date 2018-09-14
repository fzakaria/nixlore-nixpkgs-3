From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: 1.27 -> 1.29
Date: Fri, 14 Sep 2018 13:25:32 +0000
Message-ID: <46647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46647
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

rls is buggy on 1.27

Changelog: https://github.com/rust-lang/rust/blob/master/RELEASES.md#version-1290-2018-09-13

###### Things done

I tried to build with tests enabled. It first failed on some gdb tests which depend on the gdb version. I disabled them, and the next batch of tests also contained some failing tests so I gave up.

I built eog (depending on librsvg), firefox and fd (on x86_64-linux). Firefox needs a patch from upstream. cc @taku0 who has been updating firefox for some time.

cc @madjar @cstrahan @wizeman @globin @havvy @wkennington as maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46647
base-commit: aea9db9d5044b56925b968972b1c044c46b5bf71
