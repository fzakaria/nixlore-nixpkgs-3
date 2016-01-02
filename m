From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ati-drivers : 15.7 -> 15.12
Date: Sat, 02 Jan 2016 14:34:56 +0000
Message-ID: <12090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12090
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update and set of patches enables the latest AMD radeon driver in nixos.
The patches mainly allow building upto (and hopefully beyond) linux kernel 4.3.
While this all seems good and well - there is a matter which will need discussion or a solution to.
As of this update, AMD are dropping support for pre-GCN cards - mainly
the Radeons of series 5000 and 6000. Those cards are about 5 years old now.
In order for nixos to continue to support those cards, the version of this package
previous will still work with those cards but that version does not compile past linux 4.1.
So - does this update need forking out into a new package in order to continue support for
pre-GCN cards? (linux 4.1 is a long term support kernel.)
Is the extra work worth it or should the pre-GCN support be dropped?
If pre-GCN support is to be dropped, please take this merge as is.
If support for pre-GCN is to be maintained, would one of the maintainers of this package please
come up with a solution?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12090
base-commit: 181556f977ee026c02d79b6a8d2ab393b0cc1913
