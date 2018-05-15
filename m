From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of `crossConfig`.
Date: Tue, 15 May 2018 00:41:52 +0000
Message-ID: <40531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40531
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crossConfig` is an old way of getting `hostPlatform.config` only in cross builds. It doesn't need to exist, it make cross-specific hacks too light weight, and the code that tends to use it in practice is old and too reliant on build-time bash rather than eval-time Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40531
