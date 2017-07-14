From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: Unify and improve dynamic linker flag logic
Date: Fri, 14 Jul 2017 00:30:11 +0000
Message-ID: <27368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27368
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Besides deduplicating overlapping logic, clear warning messages were added for:

 - No glob/path for dynamic linker provided (use default glob)
 - Glob did not expand to anything (don't append flag)
 - glob expanded to multiple things (take first, like before)


###### Things done

Build stdenv on both Linux and Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27368
base-commit: 1ebb05993248af41a0fa2b6c95f02410e6f86a6a
