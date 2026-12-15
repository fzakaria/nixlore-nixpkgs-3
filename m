From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.42.00 -> 6.42.02
Date: Tue, 15 Dec 2026 22:56:54 +0000
Message-ID: <602988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602988
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update ROOT, and also set the C++ standard to C++20 explicitly. That's because of ROOT also being a C++ interpreter, and downstream project that use the interpreter need to use a consistent C++ version. And right now, because ROOT takes the default C++ version of the compiler, the ROOT C++ version is inconsistent between Linux and Nix Darwin (C++20 vs. C++17), which makes things unnecessarily complicated.

FYI, @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602988
base-commit: 769f2ab92916da6447ebc1c8568d247cf60b6dc9
