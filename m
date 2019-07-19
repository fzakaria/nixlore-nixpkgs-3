From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] esy: init at 0.5.8 (aborted attempt)
Date: Fri, 19 Jul 2019 18:44:33 +0000
Message-ID: <65098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65098
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aborted attempt to add the esy package manager to nixpkgs.  I think I was almost there to get its dependencies, but I have no idea if building it like a dune package would have been enough to make it work.  The last hurdle has been with cudf and dose3.  The first problem when building dose3 was a string-byte problem, fixed by pinning the ocaml version of esy to 4.05.  I don't know how to fix the next one: dose3 attempts to find a cudf.cmxa in a folder that contains a cudf.cma but no cmxa.

This submission is in the hope that this PR can be partially salvaged and my work was not totally useless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65098
base-commit: afa6c910a9bae89064d8de3e734b61b78a61f97f
