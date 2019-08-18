From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: support phases with buildCommand?
Date: Sun, 18 Aug 2019 11:41:59 +0000
Message-ID: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `buildCommand` means no phases are run, because it returns immediately: https://github.com/NixOS/nixpkgs/blob/f2c619fae8e2b82cde03c91bad45cf7f30b4841a/pkgs/stdenv/generic/setup.sh#L1270-L1283

This looks deliberate, but why? / would it be unreasonable to support either mode of usage?

My use case would be using `.overrideAttrs` with a phase, on the result of a trivial-builders.nix builder that's based on runCommand. 

(I'm using `writeShellScriptBin` and want to use `wrapGAppsHook`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66826
