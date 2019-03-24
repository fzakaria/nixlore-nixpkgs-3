From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Firefox configurable
Date: Sun, 24 Mar 2019 08:08:15 +0000
Message-ID: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the same as #57554, except for the implementation, which differs. This pull request patches the browser to take the configuration directories from environment variables, which can then be set in e.g. the wrapper (the original pr did some symlink trickery).

###### Things done

I tested this with firefox on NixOS, but I did not, and probably cannot test it on darwin.
~~Also as is, this also patches all the variants of firefox, we may want to limit that to just firefox?
The tor-browser-bundle in particular already has some code that deals with AutoConfig in its derivation, I am not sure how this fits together.~~ I pushed changes to only patch firefox proper.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58195
base-commit: 9f889a4da31bdedb9200f37b4875b728be7d9702
