From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: openssl/libcrypto errors in various games
Date: Sun, 02 Apr 2017 02:59:27 +0000
Message-ID: <24555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24555
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Causes launch failure.

`
./runner: relocation error: ./runner: symbol ENGINE_load_builtin_engines, version OPENSSL_1.0.0 not defined in file libcrypto.so.1.0.0 with link time reference
`

So far I've seen this error message in:

- Life Is Strange
- Cook, Serve, Delicious!

### Steps to reproduce

Install Steam. Install one of the above games.  Run steam in a terminal where you can see the log output.  Run one of those games.  See it fail.  Sadface.

## Technical details

* System: NixOS 17.03
* Nix version: 1.11.8
* Nixpkgs version: 0c041520c308057159ba806457c02432920f372f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24555
