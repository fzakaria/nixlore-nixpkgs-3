From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support generating DSA-like DH parameters
Date: Thu, 06 Dec 2018 11:06:50 +0000
Message-ID: <51617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51617
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service provided in `security.dhparams` is very slow for large bit sizes.
[This SE answer](https://security.stackexchange.com/a/95184) explains that it's because OpenSSL tries by default to generate a "strong prime" which is very computationally expensive task. It suggests using the `-dsaparam` option which should be equally secure.
My experience shows that it's orders of magnitude faster (seconds instead of hours), so it would be useful to support that mode, possibly as an option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51617
