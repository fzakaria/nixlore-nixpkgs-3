From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdk-pixbuf: fix setup hook
Date: Sun, 01 Dec 2019 14:38:18 +0000
Message-ID: <74785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b78e84097fab tried to make the script better but used the wrong test
syntax: `[[ 113 > 99 ]]` is false. This caused the librsvg not being added
to `$GDK_PIXBUF_MODULE_FILE`.

Fixes: https://github.com/NixOS/nixpkgs/pull/73586#issuecomment-560106317

cc @Ericson2314 @c0bw3b @d-goldin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74785
base-commit: a4bbc84e166f0eda8bf1f254afd27b155cf5180e
