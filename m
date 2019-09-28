From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exim CVE-2019-16928 RCE
Date: Sat, 28 Sep 2019 09:52:52 +0000
Message-ID: <69811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69811
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a heap-based buffer overflow in string_vformat (string.c).
The currently known exploit uses a extraordinary long EHLO string to
crash the Exim process that is receiving the message. While at this
mode of operation Exim already dropped its privileges, other paths to
reach the vulnerable code may exist.

Version 4.92.3 will be released in the next 48 hours.

References:
  * https://bugs.exim.org/show_bug.cgi?id=2449
  * https://seclists.org/oss-sec/2019/q3/253

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69811
