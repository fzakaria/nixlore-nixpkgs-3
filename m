From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: find -perm /mode doesn't work on Darwin
Date: Wed, 29 Jul 2015 16:12:00 +0000
Message-ID: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix works on cygwin but nixpkgs use a deprecated syntax which does not work with the latest cygwin anymore.

-perm +0100 should be -perm /0100

EDIT: after doing that change, Darwin has problems, likely due to using some ancient version of findutils.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9044
