From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed: very ancient version of nwjs
Date: Mon, 19 Mar 2018 07:24:49 +0000
Message-ID: <37361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37361
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zed uses the binary release of `nwjs 0.9` (at this time still called `node_webkit`), while the newest version is `0.29`.

As this is basically a Chromium binary that can execute arbitrary Javascript and deliberately breaks all sandboxing features, we should at least keep it on a current version.

cc @Ma27 

I’m pushing an update of `nwjs` to 0.26 at the moment, but the `zed` package can’t handle it, so I’m pinning to `0.9` for the time being.
https://github.com/NixOS/nixpkgs/pull/27882

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37361
