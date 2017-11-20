From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin CF framework shenanigans don't help with python and interpreters
Date: Mon, 20 Nov 2017 14:07:33 +0000
Message-ID: <31865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31865
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix @LnL7 added for the CF.framework rpath generally works fine, but can still hurt us with interpreters and other dlopen-based references. I'm currently dealing with an issue around `pythonPackages.hupper`'s testsuite importing `pythonPackages.watchdog` and segfaulting as a result. For now I'm just going to take out the `watchdog` reference on Darwin, but we need a better solution in general.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31865
