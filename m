From: "pGarlick" <pGarlick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-instantiate --strict --eval` not terminating
Date: Tue, 20 Dec 2016 15:49:08 +0000
Message-ID: <21309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21309
X-GitHub-Login: pGarlick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## In recent versions of Nixpkgs the 'nix-instantiate --strict' command does not terminate.  For example, using commit b02e6cc of nixpkgs, the following command:

$ nix-instantiate --strict --eval --xml -A opencascade_oce /data/paul/sourceCode/nixpkgs | wc -c

produces:

trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
error: stack overflow (possible infinite recursion)
701463173

So, approximately 700 MB of xml is generated before the process crashes.  This also occurs with all the other packages I have tried (-A gmsh, for example, instead of -A opencascade_oce).

However, if I rewind to a previous commit (f22817d is the commit for the 16.09 tag):

$ git checkout f22817d

Then the same command produces:

trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `types.list' is deprecated; use `types.listOf' instead
18727208

This time only 19MB of xml is produced and the process terminates.

It appears that the 'infinite recursion' problem has been introduced between the earlier version, 16.09, and the current version.  Is this a bug?  Is it possible to predict whether 'nix-instantiate --strict' will terminate or not?

## Technical details

* System: Ubuntu 16.04.1 LTS
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21309
