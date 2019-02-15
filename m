From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idea: Package search tree
Date: Fri, 15 Feb 2019 07:37:57 +0000
Message-ID: <55805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55805
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i was trying to install the tools for the haskell programming language.
I searched both "ghc" (which I would have expected to show up immediately in search) and "haskell" just in case ghc was contained in a metapackage for the entire language (including ghci and runghc). Neither were helpful. 

This is a problem

*edit: I found ghc on third page after three tries...proving this is a problem, particularly for larger lists*

### Solution

Display a dependency tree to users on the website for search results. Top level nodes are metapackages or apps. Child nodes are their dependencies (libraries and build tools).

**Implementation**
Analyze package dependencies and store the dependency tree in a database; then display a tree view on the website, so that users can quickly identify which packages are the ones they're looking for.

**Plugins**
Plugin packages should be listed separately from main programs. Plugins clutter up the list, and are not strictly hierarchical. They often are glue between two programs or a program and a library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55805
