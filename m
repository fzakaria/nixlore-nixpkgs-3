From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rewrite chroot-user.rb in C/C++
Date: Wed, 28 Sep 2016 15:57:28 +0000
Message-ID: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/build-support/build-fhs-userenv/chroot-user.rb` consists mostly of syscalls (including `fork()`). There are even Ruby-specific workarounds. C/C++ would be a better language for the task. This should also reduce closure size and startup time of FHS-sandboxed apps (Ruby needs to load itself and its libraries from disk).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19047
