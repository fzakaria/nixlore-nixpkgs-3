From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Provisional: upgrade Mono -> 3.2.8 + LLVM support
Date: Fri, 14 Mar 2014 11:16:25 +0000
Message-ID: <1945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1945
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major upgrade of Mono. I have only provisionally tested it because I needed FSharp for some other things (I'll submit a PR for that too).

This also adds LLVM support for Mono - it requires a private LLVM fork. On top of that, Mono needs to correctly point to the right LLVM binary location in the store (why it doesn't do this by default, I have no idea). But otherwise it seems to work nicely with some good speed improvements for some programs.

I'll hopefully get around to double-checking all this more sometime soon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1945
base-commit: e443c6d3fae6214bcae16e25d49fe0d8976fda32
