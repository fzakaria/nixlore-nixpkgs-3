From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unarj probably vulnerable to buffer overflows, directory traversal
Date: Sun, 12 Apr 2015 05:55:05 +0000
Message-ID: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arj 3.10.22 is vulnerable to [CVE-2015-2782](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-2782), [CVE-2015-0557](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-0557) and [CVE-2015-0556](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-0556).  The text doesn't say whether it applies to older versions.

Note: nothing in nixpkgs depends on unarj.

nixpkgs has unarj rather than arj, but I suspect the code is at least related after a cursory glance at `decode.c` in both projects.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7332
