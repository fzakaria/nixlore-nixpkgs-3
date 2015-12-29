From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] goPackages: start restructuring packages
Date: Tue, 29 Dec 2015 01:08:55 +0000
Message-ID: <12010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12010
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new scheme that I think avoids a lot of repetition resulting from the fact that the vast majority of the go package ecosystem lives on GitHub, and it's fairly common practice for people to depend on forks
with identical names.

This scheme structures a subset of the go package universe after GitHub namespaces, so all packages are scoped by author and then by repo. In the simplest case, all one needs to provide for a given owner/repo case is an attrset containing the revision and a sha256 for it. One can still obviously add more attributes for more complicated builds.

To save users (and other developers) from having to qualify all package names (like `hashicorp.consul` or `spf13.hugo`), I implemented a simple flattening scheme, where if the package name is unambiguous, one can refer to it unqualified. If it ambiguous, I throw an error explaining the ambiguity, telling the user to use a qualified attribute path.

This change doesn't, as far as I can tell, change any hashes.

If people like the proposal, we can start progressively moving things from the less structured attrset to the more structured one.

cc @wkennington (this is the thing we talked about on IRC) @lethalman @benley and other go contributors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12010
base-commit: c953334c75eece0e20e3d42f8313ef3e2b2ad389
