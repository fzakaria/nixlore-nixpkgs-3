From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] common-updater-scripts: Support SRI-style hash
Date: Thu, 30 Jan 2020 20:51:07 +0000
Message-ID: <78913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some fetcher functions support SRI-style `hash` attribute in addition to legacy type-specific attributes. When `hash` is used `outputHashAlgo` is null so let’s complain when SRI-style hash value was not detected.

Such attributes match the form `${type}${separator}${hash}`: True SRI uses dash as a separator and only supports base64, whereas Nix’s SRI-style format uses a colon and supports all the same encodings like regular hashes (16/32/64).

To keep this program reasonably simple, we will upgrade Nix’s SRI-like format to pure SRI instead of preserving it.

Relevant code:
* https://github.com/NixOS/nixpkgs/commit/267c8d6b2fea05bc811c8e2c2f4529b1436eeb9a
* https://github.com/NixOS/nix/blob/50d483a2c1c77bef1bab742eb8708626a61dc00e/src/libutil/hash.cc#L128-L206

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78913
base-commit: d765d00a79f709d87b0f7cc18ad1edb66dfb9fe0
