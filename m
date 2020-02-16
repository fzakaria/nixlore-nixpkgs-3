From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Marcus7070/spyder
Date: Sun, 16 Feb 2020 10:06:44 +0000
Message-ID: <80084.c586688386@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084#issuecomment-586688386
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Todo:

- [ ] Add qdarkstyle <2.7 for electron-cash and electrum

---

Almost there, but I'm getting test failures with `python27Packages.python-language-server`, specifically `test_flake8_no_checked_file` and `test_flake8_lint` both fail during a subprocess call with `OSError: [Errno 2] No such file or directory`.

pyls version 29.1 was the previous nixpkgs version and it still builds successfully. In 29.2 pyls started using subprocess. https://github.com/palantir/python-language-server/commit/5850ac0d647863f7f049ab6f07a5e18a152bf3de#diff-12a2d0e8313818662c49cc658cd8e8ae

I don't think I know enough to fix this one. @Mic92 (the maintainer), do you have any suggestions?
