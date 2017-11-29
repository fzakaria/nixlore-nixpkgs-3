From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/doc/manual: incompatibilities are not reflected
Date: Wed, 29 Nov 2017 08:46:34 +0000
Message-ID: <32156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32156
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 

## Issue description

Backward incompatibilities as listed in the release notes are often not reflected in the manual. Users first read the deprecated documentation, and when it doesn't work, they might discover it's a known backward incompatibility.

### Steps to reproduce

Search the manual for keywords in the backward incompatibilities section of the release notes.

e.g.: The [release notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-17.09-incompatibilities) say "The postgres default dataDir has changed from `/var/db/postgres` to `/var/lib/postgresql/$psqlSchema` (...)"
while the [manual](https://nixos.org/nixos/manual/index.html#idm140737316209456) still contains "By default, PostgreSQL stores its databases in `/var/db/postgresql`."

## Proposed solution

1. For a new release, make it a requirement that the manual matches the backward incompatibilities.
2. Go over all listed backward incompatibilities and check the manual. Most recent first.

I 'm willing to contribute to both. I started with PR #32143.

Should we create a pull request per modification, or group several commits in a single pull request?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32156
