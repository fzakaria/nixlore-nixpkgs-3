From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox is slower than firefox-bin
Date: Wed, 25 Dec 2019 04:40:08 +0000
Message-ID: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Repeated test runs of https://browserbench.org/Speedometer2.0/ in a clean Firefox profile show that nixpkgs firefox scores about 68.5, while Mozilla's firefox-bin scores 82 (both tested on Intel 4790K).

Mozilla builds Firefox with [Clang and LTO](https://glandium.org/blog/?p=3888), maybe should do that too?

**To Reproduce**
Steps to reproduce the behavior:
1. Install firefox and firefox-bin on NixOS master.
2. Run https://browserbench.org/Speedometer2.0/ a few times using both
3. Observe firefox result is ~83% of the firefox-bin result

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.5-hardened, NixOS, 20.03.git.14e375c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`

cc maintainers @edolstra @andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76484
