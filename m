From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangStdenv does not work
Date: Sun, 04 May 2014 19:49:19 +0000
Message-ID: <2502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2502
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any expression on darwin which sets `stdenv = clangStdenv` fails to build claiming that the C compiler cannot create executables.

This is the same issue as #2208, but it more serious than I thought, so I'm raising it as a separate issue.

To reproduce just change anything to use `clangStdenv` on darwin, like the `glib` build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2502
