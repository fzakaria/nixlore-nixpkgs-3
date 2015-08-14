From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv fails on empty list
Date: Fri, 14 Aug 2015 09:00:06 +0000
Message-ID: <9248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9248
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv fails on empty list. For example, the following fails to build:

testenv = pkgs.buildEnv {
  name = "test";
  paths = [];
  pathsToLink = ["/bin"];
};

Whereas changing pathsToLink to the default makes an empty list work:
testenv = pkgs.buildEnv {
  name = "test";
  paths = [];
  pathsToLink = ["/"];
};

The same is true if only one package is included in the list to paths.

Any hints on how to solve that issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9248
