From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-3.9: Include Polly optimiser
Date: Sun, 04 Dec 2016 06:30:30 +0000
Message-ID: <20890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20890
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with Polly/LLVM 3.9, all that is needed to use Polly is download and extract the Polly source to `llvm_tools/polly` before building. After that, it's [just a matter](http://polly.llvm.org/docs/ReleaseNotes.html#polly-directly-available-in-clang-opt-bugpoint) of passing "-mllvm -polly" to clang to use it.

Thus, there should be a flag to download and build Polly in the llvm derivation (and preferably enabled by default).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20890
