From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkRemovedOptionModule: assert on removed options
Date: Wed, 25 Sep 2019 15:16:48 +0000
Message-ID: <69419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69419
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to ignore config that can mess up machines. In general
this should always fail evaluation, as you think you are changing
behaviour and don't, which can easily create run-time errors we can
catch early.

cc @disassembler @lheckemann @grahamc @fpletz @samueldr @flokli @arianvp 

PS. Those `options.assertions` passthroughs are weird submodule cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69419
base-commit: b443d2cd66588cb639a509e97db844259374c9b6
