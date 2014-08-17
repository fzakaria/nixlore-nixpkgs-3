From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prefetch-git: output human-readable rev to stderr
Date: Sun, 17 Aug 2014 21:05:09 +0000
Message-ID: <3650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3650
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way, the stdout stays compatible with nix-prefetch-{bzr,svn,hg} and it's easier to write scripts that work for all fetchers without special casing. 

If stderr is not the right place for this kind of information, we could also use an environment variable to control output of the human readable rev. 

Another possible implementation could either be to make the human-readable the default (if available, otherwise fallback to rev) or to extend the other scripts to also include human-readable versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3650
base-commit: b8866772d8667f84b0510eb891f709397627799d
