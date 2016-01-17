From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Erlang: Pass buildPlugins to rebar3-nix-bootstrap from buildRebar3
Date: Sun, 17 Jan 2016 20:03:28 +0000
Message-ID: <12444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12444
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To successfully build rebar packages, it needs to be provided with
rebar3 plugins used to build it. This change passes them to env
variable. From there rebar3-nix-bootstrap takes them and symlinks into
_build/default/plugins.

This goes together with https://github.com/erlang-nix/rebar3-nix-bootstrap/pull/2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12444
base-commit: 101125d1844ba2dbc8e21c546a0ec77ea5db02ce
