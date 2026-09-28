From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Git v3 breaking changes planning
Date: Mon, 28 Sep 2026 15:40:12 +0000
Message-ID: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260928154012.pwQ5PsTZgV_wWHMl-pQ6_z-a14QZ3eNhaXFWsb9_G4g@z>

Git v3.0 is coming. As of 28 September 2026, Git upstream have not agreed or committed to any particular date, but spring 2027 has been proposed. This version will introduce a bunch of breaking changes for _a lot_ of the Nixpkgs ecosystem, especially `fetchgit`, so I'm raising this issue to track what those are and how we're resolving them.

More context and background
Quoting Johannes Schindelin's summary from the Git Contributor Summit <https://lore.kernel.org/git/5cc325c6-579e-4fed-7071-a3ff98d51ccb@gmx.de>:

> The proposed target is spring 2027: v2.56 in September 2026, v2.98 in December, then v2.99 and v3.0 next spring. The jump in version numbers is intended to signal the approaching breaking changes. March and April were both mentioned; the precise timing is not settled.
>
> There was agreement on releasing v2.99.1 and v3.0 together, differing only in the BREAKING_CHANGES (v3.0 switches them on). That keeps the transition separate from another round of feature development.

The v2.99 version provides an escape hatch if we need it, and it seems likely that someone in the OSS community will keep providing support and patches for v2.99 for at least several years. I expect Nixpkgs will want to provide `git2` packages once v3.0 comes out. Nonetheless, I'd prefer us to stay on the fully supported upstream release as much as possible, which means working out how we deal with all the breaking changes.

I'll raise separate issues for separate problems / decision points / &c, and try to keep this top-level issue updated with links and references as appropriate. If you find a problem, feel free to note it here and/or raise a separate issue.

This is my first attempt at running this sort of big project in Nixpkgs. I'm very happy to take hints and suggestions on how to handle things if you think there's anything I'm missing! Feel free to comment here or reach out to me privately.

## Critical fixes

* [x] Rust support: #567405 (@winterqt)
* [ ] Build failures:
    * [ ] `test.fetchgit` + `fetchgit { leaveDotGit = true; ... }`: #571319
    * [x] `python3Packages.dunamai`: #571330 / #574373
    * [ ] `git-lfs`: #571745  / #587608
    * [ ] `nix`/`nix-functional-tests`: #571765
    * [ ] `python3Packages.dulwich`: #574788
    * [x] `flutter`: #575366 / #575372
    * [ ] `python3Packages.uv-dynamic-versioning`: #587100
    * [ ] `fetchgit` with upstream default hash format change: #589545
* [ ] External dependencies:
    * [x] `nix` flakes lack support for git with sha256: NixOS/nix#9980 / NixOS/nix#14526

## Optional extras

* [x] Allow building Git v2 packages with breaking features enabled: #567771 (@me-and)
* [x] Ensure Rust support: #572076
* [ ] Support fetching sha256-based Git repositories: #584087

## Decisions / planning / philosophy

* [ ] Scheduling and release planning: #570457
* [ ] Identify blocking problems: #571767
* [ ] Handling build failures in `pkgsArocc`: #574360 (might move to "critical fixes" or "optional extras" depending on discussions in that issue)

Tagging relevant parties:

* Git maintainers: @wmertens @kashw2 @me-and @philiptaron @zivarah
* fetchgit: ...?
* Others: @winterqt, ...?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567918
