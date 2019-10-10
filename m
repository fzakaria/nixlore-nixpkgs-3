From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 10 Oct 2019 13:13:20 +0000
Message-ID: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tensorflow 2.0 was released. This is WIP. The only testing I did for now was to build the py3, non-cuda variant on aarch64 using the community builder. Things to do:

- more testing
- fill in cuda hash
- think about whether or not we want to enable cuda by default, as upstream seems to do now. Least surprise for users, easiest to handle. But annoying since cuda is unfree, thereby "infecting" tensorflow.
- somehow keep 1.14? It is problematic to mix python versions, so maybe we shouldn't do it. I think users could just use tf 2 in its compatibility mode instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70910
base-commit: 783184f7724c7f340c2b76a555b42ea67c5ff670
