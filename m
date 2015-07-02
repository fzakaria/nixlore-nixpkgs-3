From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: import impure GIT_PROXY_COMMAND and SOCKS_SERVER
Date: Thu, 02 Jul 2015 18:21:01 +0000
Message-ID: <8605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8605
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This was rebased against staging. Old PR: https://github.com/NixOS/nixpkgs/pull/5796)

These environment variables allow using fetchgit with git:// URLs using
the SOCKS proxy technique described in 'Using Git with a SOCKS proxy':

  http://www.patthoyts.tk/blog/using-git-with-socks-proxy.html

Briefly, GIT_PROXY_COMMAND is set to a script which invokes connect[1],
which reads SOCKS_PROXY, which might be pointing to a local instance of
'ssh -D'.

[1] pkgs/tools/networking/connect

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8605
base-commit: 6b55ca513d20b0d82734527378a669cda4d177b1
