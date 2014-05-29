From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change stdenv on darwin to not set NIX_ENFORCE_PURITY
Date: Thu, 29 May 2014 07:45:35 +0000
Message-ID: <2788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2788
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #2502, but it should only be necessary when clangStdenv is being used.  The regular stdenv on darwin does not need this patch; I'm just not sure of the best way to bring that decision down to this point.  Also, I'm unclear as to which hordes of evil I'm inviting to the party by unsetting this.

See the notes in #2208 for the error being raised in ld-wrapper.sh which prompted me to make this change.  With it, I can now build derivations that require clangStdenv, like emacs24 and SDL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2788
base-commit: d58370db24611bc58cad4fd7ca418075d49431b0
