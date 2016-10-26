From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 13:42:53 +0000
Message-ID: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibc` includes `iconv` functions so we used to have `libiconvOrNull` to avoid a spurious build input on systems that have `glibc` as their libc. We removed this in #6166 (for good reason, IMO) and now just have `libiconv` as an alias for `glibc` on those systems. Unfortunately, including `glibc` as a build input puts its include headers on the search path with `isystem` instead of just using the `idirafter` baked into the cc wrapper, which means glibc's headers are no longer searched last in the list as desired. This leads to the bug referenced in #19834 (see discussion on #19859 ), and in general will cause problems for anything that builds with libc++, depends on libiconv, and references `<cmath>` on glibc systems.

I'm not sure the best solution here. We could ignore instances of the c library our compiler is built with in build inputs, we could have some logic in glibc's setup hook to tell it to add `idirafter` instead of `isystem`, we could bring back `libiconvOrNull` or something like it... None of these seem obviously good or obviously awful. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19895
