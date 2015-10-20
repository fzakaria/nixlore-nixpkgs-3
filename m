From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 12:11:04 +0000
Message-ID: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across some code that fails in build-fhs-userenv, due to (insufficient) UID mapping in the user namespace.

The code is from Buildroot and is basically `fakeroot -- chown -R 0:0 some-dir`. The problem is that UID/GID 0 is not mapped in the user namespace: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/chroot-user.rb#L110-L111.

The question is whether it's at all _possible_ to do what I want, as an ordinary, non-root user.

I read https://lwn.net/Articles/532593/ and http://man7.org/linux/man-pages/man7/user_namespaces.7.html, but it's still not clear to me whether it's possible or not to have a `/proc/self/uid_map` file containing something like `0 0 $MAX_UID`. All my attempts so far have failed :-/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10496
