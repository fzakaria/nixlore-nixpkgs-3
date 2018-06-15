From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for compilers and build tools in profiles
Date: Fri, 15 Jun 2018 01:14:57 +0000
Message-ID: <42059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42059
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning to use nix as a package manager for my development toolchain, but not do the actual development in nix, is that a supported use case?

I've hit some issues and have been sending in PRs to resolve them, but looking into it more the issues I've been hitting might have been derivations just working as intended.

https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F explains that library derivations in Nix only work when used in a nix environment, be it nix-shell or within nixpkgs.

Is the same true for all development derivations, for example compilers and build tools?

Examples:
1. clang++ doesn't work outside of nix-shell on darwin, but it does on linux, and I'm not sure which of the two is correct (#41589).
2. wrapCC creates compiler wrappers to handle the way flags from dependencies are propagated in nixpkgs, but those wrappers are unnecessary when using the compilers from profiles.
3. in the bazel derivation `bin/bazel` is a script that wraps bazel to make it use clang and java from nix, instead of resolving it from the caller's `PATH`, so that it can be used from within nixpkgs, but it results in a bazel that doesn't function correctly when installed.

If existing development derivations are meant to be only used in a nix environment, would it be ok to add new derivations for use outside of a nix environment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42059
