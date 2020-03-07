From: "Meinersbur" <Meinersbur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Sat, 07 Mar 2020 21:51:17 +0000
Message-ID: <81819.c596141099@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-596141099
X-GitHub-Login: Meinersbur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The non-polly flavour doesn't understand `-polly`, while the former, based on `llvm-polly` does. In the `llvm-polly` build, we simply add `polly` as a subdirectory into `$sourceRoot/tools`. The `clang` build then picks it up from there via `cmake` config file. No `LLVM_ENABLE_PROJECTS=polly` (or such) flags are needed.

In course of moving to the git monorepository, LLVM changed the project layout from polly in the `llvm/tools` subdirectory to polly in a sibling directory of llvm, i.e. a top-level directory in the monorepository (like all the other LLVM subprojects). The mechanisms are slightly different. While before the monorepository, you could assume that if somebody explicitly checked-out polly they also want to activate it (i.e. the project is enabled by default of the repository is present), with the monorepository nearly everyone has it checked out (To explicitly enable it, use LLVM_ENABLE_PROJECTS=polly).

Since the the developers, including me, are using the monorepository layout, the subproject layout will be less-and-less tested, and I expect it to be removed at some point to simplify the build system.
