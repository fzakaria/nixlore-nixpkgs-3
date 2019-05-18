From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub allows hash and content specified to diverge
Date: Sat, 18 May 2019 23:33:43 +0000
Message-ID: <61690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61690
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
fetchFromGitHub (and its friends as well?) can effectively "accept" hashes which do not match the referenced content. This happens in https://github.com/NixOS/nixpkgs/pull/61674 for example, where the revision was changed, but the hash wasn't updated accordingly by accident.
This is probably due to caching. The hash remains the same, so there is no attempt to rebuild the derivation, which would detect the mismatch. So the content-hash combination as specified in the nix file becomes invalid, but this is not detected.

### Steps to reproduce
Build a derivation which uses fetchFromGitHub, then change rev without changing the hash.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61690
