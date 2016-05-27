From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpipeline: fix build for osx
Date: Fri, 27 May 2016 13:33:55 +0000
Message-ID: <15754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15754
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As describedin https://github.com/NixOS/nixpkgs/issues/15694 libpipeline currently does not build on OSX. This is because libpipleine uses error.h which relies on `program_name` to exist which is used for error reporting (`error_at_line` prints the program name). However BSD does not set `program_name`. 

This PR applies a patch (for darwin only) which adds `const char* program_name = "libpipeline"` to fix builds on OSX.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15754
base-commit: aa4e1093c5c0ceb2a69b8b565d9fd51c2b791136
