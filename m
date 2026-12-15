From: "vmbr068" <vmbr068@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] cloudflare-warp: fetch sources from versioned download endpoint
Date: Tue, 15 Dec 2026 21:28:13 +0000
Message-ID: <602962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602962
X-GitHub-Login: vmbr068
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`pkg.cloudflareclient.com` only keeps the latest `.deb` in its pool, so the source of `cloudflare-warp` 2026.3.846.0 on release-26.05 now 404s and the package can't be built.

This switches the Linux sources to the versioned `downloads.cloudflareclient.com/v1/download/...` endpoint, the same one master already uses (from 9a32567cd78f). Old releases stay available there. The version and hashes are unchanged: the files are identical, and `name` keeps the same store path.

The version bump is left out, since newer releases need extra dependencies and are better left on master.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux (source fetched, hash verified)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602962
base-commit: 291cb0214e35a95726da7c2305c6fe66afdacecb
