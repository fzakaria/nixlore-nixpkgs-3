From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `-fstack-clash-protection` hardening (and enable by default?)
Date: Thu, 10 Jan 2019 12:46:33 +0000
Message-ID: <53753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53753
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be good for the security of NixOS to compile user-space with `-fstack-clash-protection`. It should probably be added either as a new hardening flag or perhaps included as part of the `stackprotector` flag.

## Motivation

[CVE-2018-16864](https://www.qualys.com/2019/01/09/system-down/system-down.txt) and [CVE-2018-16865](https://www.qualys.com/2019/01/09/system-down/system-down.txt) describe new vulnerabilities and exploits in systemd which `-fstack-clash-protection` can mitigate, according to the linked advisory:

> SUSE Linux Enterprise 15, openSUSE Leap 15.0, and Fedora
28 and 29 are not exploitable because their user space is compiled with
GCC's -fstack-clash-protection

However, since NixOS doesn't compile user-space with `-fstack-clash-protection`, it's likely to be vulnerable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53753
