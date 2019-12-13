From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix manylinux packages
Date: Fri, 13 Dec 2019 10:20:57 +0000
Message-ID: <75596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75596
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #### Motivation for this change

This makes sure that the `lib` output is used whenever available. Working on manylinux support for [poetry2nix](https://github.com/nix-community/poetry2nix) I noticed problems with missing libraries and realized this was because some of the buildInputs where the `bin` outputs and thus patching via `autoPatchelfHook` failed. 

###### Things done

Applying lib.getLib` to make sure we get the library outputs as buildInputs. I tested that it actually works with my WIP poetry2nix code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75596
base-commit: 8d2139d063db51422cee45090231d423fd72cbdf
