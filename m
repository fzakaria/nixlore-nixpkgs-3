From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl for private resources
Date: Sat, 16 Dec 2017 02:40:22 +0000
Message-ID: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using Nix in a company, some resources are needed to be retrieved from private webservers. These require (for instance) an Authentication header. Currently I don't see a trivial way to make such build processes seamless:

* There is fetchurl, but adding a username and password to each url altering the build process.
* There is requireFile, which does not actually download files at all. This makes the process very cumbersome as each new version of each application needs to be re-prefetched manually.

For Git, there is `fetchgitPrivate`, but it seems that the general consensus is that it is hard to setup.

What options are available (or what options need to be created) for retrieving files from private resources?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32732
