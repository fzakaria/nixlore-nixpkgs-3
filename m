From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass: correctness issues
Date: Sun, 26 Feb 2017 19:24:32 +0000
Message-ID: <23223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23223
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the .nix:

>    installFlags = [ "PREFIX=$(out)" ];

You probably should add "WITH_ALLCOMP=yes BASHCOMPDIR=...", filling in each of the COMPDIRs with the paths that Nix uses (which are mentioned earlier in the same .nix file). See https://git.zx2c4.com/password-store/tree/INSTALL for more details. Alternatively, see what the homebrew formula does -- https://github.com/zx2c4/homebrew-core/blob/fb83d4a39f5bef83f1f5cda047ff40b5ede1f965/Formula/pass.rb#L22

Finally, are you sure `PREFIX=$(out)` is what you want? I don't know how .nix usually does things, but I imagine you actually want `DESTDIR=$(out)` and `PREFIX={something else}`. It should follow the usual pattern of Makefile-based installations.

@fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23223
