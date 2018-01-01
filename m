From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of `crossAttrs`
Date: Mon, 01 Jan 2018 23:42:25 +0000
Message-ID: <33302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33302
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a needless abstraction. Just use `stdenv.lib.optionalAttrs (stdenv.hostPlatform != buildPlatform) { .. }`, or more ideally condition on the individual fields. 

CC @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33302
