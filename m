From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Mon, 21 Aug 2017 00:52:05 +0000
Message-ID: <27319.c323623422@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-323623422
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I could be misunderstanding your comment, but the problem this PR solves isn't that you couldn't use `extend` inside the package set. The problem that currently exists is that anyone with a `haskellPackages` is not able to call `extend` on it without then losing the `override` function. The `extend` that currently exists on `haskellPackages` is just broken. The changes made in this PR are necessary to fix it, because the current model for `extend` in `haskellPackages` ignores `override` entirely.

That said, I will agree that it ought to be inadvisable for a package set's definition to make use of its own `extend`, so I could see an argument for removing the "output" stuff in `callPackageWithOutputWith` from this PR.
