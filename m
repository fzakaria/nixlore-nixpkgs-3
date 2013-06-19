From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] php53: fix on darwin
Date: Wed, 19 Jun 2013 04:16:33 +0000
Message-ID: <650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/650
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add libssh2 to build inputs (configure fails without this)
- link with stdc++
- add icu/lib directory to DYLD_LIBRARY_PATH (and wrap binaries with this
  environment variable
- add libiconv to build inputs
- fix --with-iconv configure flag (was --with-iconv-dir which is not a valid
  flag)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/650
base-commit: a80642ccbf31a6e790cdd89fb77031216466fc1f
