From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Sun, 24 Mar 2019 17:59:52 +0000
Message-ID: <51918.c475983551@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#issuecomment-475983551
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO all the commit messages touching nixos subtree should be formatted as "nixos/<module>: ..." or similar (they should mention "nixos" at the very least). Also "tree-wide", not "tee-wide". Similarly, changes to pkgs should be formatted as "<package name>: ...".

Run

$ git filter-branch --msg-filter 'sed "1 { s%^module: %nixos/% ; s%^pkg: %% ; s%^test: %nixos/tests: % ; s%^tee-wide: %tree-wide: % ; }"' c18bb57627a87c6f03877386ecbc2e22d81d8afd..HEAD

and then fix the odd ones like "wpa_supplicant: ..." by hand.

As to the diffs, changes to nixos subtree LGTM. Changes to pkgs subtree are a mass rebuild so they should be split into a separate PR against staging.
