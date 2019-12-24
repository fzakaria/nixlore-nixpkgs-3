From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pangox_compat: drop
Date: Tue, 24 Dec 2019 15:14:50 +0000
Message-ID: <76412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76412
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of https://github.com/NixOS/nixpkgs/pull/75909
Closes: https://github.com/NixOS/nixpkgs/issues/75790

* For `openmodelica`, it was probably also just dependency of `gtkglext` since I cannot find any reference to `pangox` in the [repo](https://github.com/OpenModelica/OpenModelica). But cannot verify build since it is broken.
* Likely the same for `anydesk` but we cannot recompile it so we had to remove it from `DT_NEEDED`. Seems to start at least.

cc @worldofpeace, @shyim (anydesk maintainer), @fionera (https://github.com/NixOS/nixpkgs/issues/75943)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76412
base-commit: 826d61e5d9602969092fb129c7e0944a2a91249a
