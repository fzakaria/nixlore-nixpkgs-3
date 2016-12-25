From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Normalize bootstrapping
Date: Sun, 25 Dec 2016 21:57:02 +0000
Message-ID: <21415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out from https://github.com/NixOS/nixpkgs/pull/21268

This PR introduces a new abstraction for dealing with stdenv bootstrapping. It doesn't really make anything shorter, but at least it enforces a consistent ideom across all of them. I've made all the stdenvs but darwin really embrace the new abstraction. Darwin is a bit bigger, and so I made minimal changes to make it use it, but I'll refactor it to make it embrace the new abstraction too if wanted.

https://github.com/NixOS/nixpkgs/pull/21268 builds on this to make cross compiling not a dirty hack.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21415
base-commit: a652099c46ceffe4b578e49a9870dedee6232a0a
