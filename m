From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patch guile-config to know where header files are
Date: Mon, 27 Nov 2017 17:32:56 +0000
Message-ID: <32115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32115
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build programs that rely on `guile-config` for flags specifying folders for headers, it incorrectly reports their location because it assumes that the headers are stored with the binaries. In fact, they are stored in a separate derivation with `guile.dev`. Can we patch the program to know this somehow? Or should we simply patch all the programs we build to ignore `guile-config`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32115
