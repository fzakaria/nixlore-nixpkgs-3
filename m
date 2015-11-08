From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lua interpreters: refactor
Date: Sun, 08 Nov 2015 20:56:09 +0000
Message-ID: <10901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10901
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :)

This change structures lua interpreters in a similar way to python interpreters.
This is preparation for providing an appropriate setup hook for each version of lua.

Currently lua modules cannot be loaded from lua because 
LUA_PATH/LUA_CPATH (lua's PYTHONPATH) are not set during installation.
#3137 attempted to fix the problem by wrapping lua,

the PR was later reverted and feedback indicated a setup hook would be desirable.
I've written such a hook and have used it to load [luxio](https://www.rjek.com/luxio-tour.txt) from lua,
I'm using the python interpreter packages as an example, hence this refactor.

I've tested that each interpreter (5.0.3, 5.1, 5.2, 5.3) can be executed in a pure nix shell.

Hope this helps,
Richard Ipsum

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10901
base-commit: adb74ad2f935e2ec66b799d6a001825fc6736c85
