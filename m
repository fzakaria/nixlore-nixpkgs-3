From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Tue, 25 Apr 2017 10:16:45 +0000
Message-ID: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build a copy of `llvm` with `-DBUILD_SHARED_LIBS=ON -DLLVM_BUILD_LLVM_DYLIB=OFF` but the build failed because `nix` incorrectly expanded .rsp file contents: `-Wl,-rpath,"\$ORIGIN/../lib"` in a .rsp becomes `-Wl,-rpath,\/../lib` in the arguments.

This patch introduces a parser that follows gcc documentation:

> Read command-line options from FILE.  The options read are inserted in place of the original @FILE option.  If FILE does not exist, or cannot be read, then the option will be treated literally, and not removed.
> Options in FILE are separated by whitespace.  A whitespace character may be included in an option by surrounding the entire option in either single or double quotes.  Any character (including a backslash) may be included by prefixing the character to be included with a backslash.  The FILE may itself contain additional @FILE options; any such options will be processed recursively.

Related: #11762

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25205
base-commit: 9f0de9522fd228f437e053fd360b57dd79f6da05
