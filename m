From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 17.03 is broken on ARM
Date: Mon, 03 Apr 2017 13:57:15 +0000
Message-ID: <24594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24594
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I can see, NixOS 17.03 seems to be broken on ARM architectures.

The first issue I ran into was this one: #24170 

After finding a workaround for the issue above, I ran into an issue described in the comments of this commit (specifically, the `shell-init: ...` errors): https://github.com/NixOS/nixpkgs/commit/8bfa9f528c88243578246798c7c2ddde045e0de0

The comments in the commit above seem to indicate that the following commits need to be backported to 17.03 in order to fix aarch64 builds:
* dff0ba38a243603534c99f2cf1af81c793cad98e
* 20d9edff1723363b0df1d7f44301cefffd8b3881

Also, I believe the bootstrap tools need to be updated for `armv7l` (and probably other armv* architectures?) and backported to 17.03, to fix the issue described above.

CC @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24594
