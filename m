From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Small fix in handling of "unfree" meta.license attributes
Date: Mon, 21 Oct 2013 20:04:38 +0000
Message-ID: <1109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1109
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.license is can be a string or a list of strings. But there is one
unhandled case where "unfree" (or "unfree-redistributable") is a part of
a list. It will currently not be detected as an "unfree" package and
Hydra will attempt to build it. This fixes it.

Example: http://hydra.nixos.org/build/6553461

WARNING: Untested (I don't have hydra)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1109
base-commit: 0a4d53cc5eec4cd5b88866652fc9d6daf3fb29c9
