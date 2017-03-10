From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] init hostsblock (and kwakd)
Date: Fri, 10 Mar 2017 03:55:19 +0000
Message-ID: <23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23686
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kwakd is very straightforward.

hostsblock is a pair of fancy bash scripts which overwrite `/etc/hosts` to block requests to ad networks, malware hosts, and whichever other sites you choose.  `bin/hostsblock` downloads and combines various online black-lists with your own black- and white-lists (which I exposed as package arguments), and `bin/hostsblock-urlcheck` just adds a domain you specify. 

The block in the install scripts with the varied calls to `sed` and `substituteInPlace` are patching dependency paths in the scripts without breaking them.  For instance, replacing `curl` but not `"$_v_curl"`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23686
base-commit: c216a7121545d3e5f2b0f904fe7c3fc736d9b212
