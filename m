From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] buku: 3.7 -> 3.8
Date: Tue, 14 Aug 2018 17:52:47 +0000
Message-ID: <45033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45033
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Release notes](https://github.com/jarun/Buku/releases/tag/v3.8):

> - A self-hosted http server, bukuserver, that exposes core functionality
>   - browsable frontend on a local webhost server
>   - flask default cli interface is used instead custom one
>   - handle not only api but also html request
>   - statistic page
>   - CRUD on bookmark
>   - eplaces the earlier api module
> - Import complete folder hierarchy as tags during auto-import
> - Merge tags on import even if bookmark URL exists
> - Orgfile import/export
> - Show bookmarks to be deleted before deletion
> - Merge tags during import if bookmark exists
> - Escape regex metachars in regex input

The new server component requires a bunch of new packages.

Closure size diff: 116MB -> 156MB, due to the new server component

Ping @jfrankenau @dotlambda

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45033
base-commit: 06275ccb89e717d73d9434a618d30713d81bea36
