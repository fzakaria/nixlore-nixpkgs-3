From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: patch CVE-2015-7547 [urgent, security]
Date: Tue, 16 Feb 2016 15:17:55 +0000
Message-ID: <13036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13036
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The glibc DNS client side resolver is vulnerable to a stack-based buffer
> overflow when the getaddrinfo() library function is used. Software using
> this function may be exploited with attacker-controlled domain names,
> attacker-controlled DNS servers, or through a man-in-the-middle attack.
> https://googleonlinesecurity.blogspot.co.uk/2016/02/cve-2015-7547-glibc-getaddrinfo-stack.html

This would cause a mass rebuild presumably, and @copumpkin raised some concerns about adding patches to the repo (`fetchpatch { url = http://f.nathan7.eu/cve-2015-7547.patch; sha256 = "16wjiqh88a0yqpm6p1rvjzwhx88h1wd18vgyl5lpbrldghif9q34"; }` will fetch it, but I ran into some issues trying to use fetchpatch within the glibc expressions), but I figured I'd at least PR this so we can see how we can get this fixed ASAP.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13036
base-commit: d13adb4f8d67e70856e09112a76f3fe02096f1e3
