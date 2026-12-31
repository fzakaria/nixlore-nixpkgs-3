From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2_2: init at 2.0.0; nixVersions.git: 2.37pre20261202_edcb7373 -> 2.37pre20261220_2984107c
Date: Thu, 31 Dec 2026 10:48:25 +0000
Message-ID: <605333.c8251821334@nixpkgs.nixlore.dev>
In-Reply-To: <605333@nixpkgs.nixlore.dev>
References: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333#issuecomment-8251821334
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixVersions.git` fails to build on 26.11 now, FYI: https://hydra.nixos.org/job/nixpkgs/release-26.11/nixVersions.git.x86_64-linux (and I suspect that picking the update would fix that)

Thanks for the heads-up @vcunat

I checked the Hydra failure: `nixVersions.git` on 26.11 is still at `2.37pre20261119_3705f35d`, and `#609364` (backport of `#605200`) patched `nix_2_34`/`nix_2_35`/`nix_2_36` for `libgit2` 1.9.8 and `curl` 8.24 but not `nixVersions.git`. That leaves `nix-fetchers-tests-run` failing in `GitUtilsTest.duplicateTreeEntries` (`libgit2 error code = 14`), and `2.37pre20261119` is also missing the `curl` 8.24 `unpause()` stall fix...

Even though `libgit2_2` is already on `release-26.11` (via `#606708`), picking the `nixVersions.git` update from this PR (`2.37pre20261220_2984107c`) isn't standalone on `26.11` because it would also need:
- backporting `boost193` (`1.93.0` + musl fix `9654f0e249`, scoped to `nixComponents_git`), since Nix `>= 2.37pre20261202` requires `boost >= 1.93.0` and `26.11` stops at `boost192`
- picking `dfd52640f0` (`libexpr` `flex` -> `re2c`)
- backporting `#607650` (`devenv` switching from `nixComponents_git` to `nixComponents_2_35`), otherwise `devenv` on `26.11` would hit `#606560`

:/

Alternatively, we could patch `nixVersions.git` in place on `release-26.11` via `appendPatches` with the same `libgit2` 1.9.8 test fix (NixOS/nix#17059) and `curl` 8.24 pause fix (NixOS/nix@fe6886c90b), which avoids adding `boost193` to `26.11` and doesn't affect `devenv` (`overrideSource` resets `patches`).

Do you mind checking I have that all right and let me know which approach you would prefer or if you have a different idea? Thanks again!
