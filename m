From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2_2: init at 2.0.0; nixVersions.git: 2.37pre20261202_edcb7373 -> 2.37pre20261220_2984107c
Date: Mon, 21 Dec 2026 11:21:24 +0000
Message-ID: <605333.c7910377380@nixpkgs.nixlore.dev>
In-Reply-To: <605333@nixpkgs.nixlore.dev>
References: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333#issuecomment-7910377380
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah no worries, makes sense. `pkgs/by-name/li/libgit2_2/package.nix` is gone, I parameterized `pkgs/by-name/li/libgit2/package.nix` with `version`/`hash` and version-gated `cmakeFlags`/`postInstall`/`passthru.tests`, and added `libgit2_2` in `pkgs/top-level/all-packages.nix`.

Verified `libgit2` (1.9.7) and `nixVersions.nix_2_{34,35,36}` still evaluate to identical derivations, `nixpkgs-vet` passes, and `libgit2_2`, `nixVersions.git`, and `libgit2_2.tests` build and pass.

Thoughts?
