From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Vulnerability Scanner
Date: Wed, 30 Dec 2015 14:01:19 +0000
Message-ID: <12035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12035
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a little program to do automatic vulnerability scanning of nixpkgs, based on the NVE CVE database.

It detects a bit over 100 vulnerabilities in all 15.09 packages. This number includes a lot of false positives, the checking is based on version numbers and does not (yet) detect patches.
Here is the list: https://gist.github.com/jgillich/f842c97702d2de61a6eb

Most of the older CVEs have been patched manually, but some haven't. For example XChat, a program with the last upstream release in 2010 and a vulnerability reported in 2011 that allows to "possibly execute arbitrary code". I think we need to remove such unmaintained packages wherever possible, patching them forever is not sustainable.

Code for the program is [here](https://github.com/jgillich/nix-audit), written in Node. Thanks to streams Node works pretty well, but there doesn't seem to be a library to parse anything else than semantic versions, so stuff like `1.0.1q` from OpenSSL just gets ignored. It's just a prototype and doesn't interact with the local nixpkgs, so if another language would be a better fit, I'm open to rewriting it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12035
