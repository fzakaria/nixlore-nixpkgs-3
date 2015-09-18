From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claws-mail: fix attachment MIME detection, enable parallel build
Date: Fri, 18 Sep 2015 11:37:38 +0000
Message-ID: <9915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9915
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for shared-mime-info to Claws, to fix attachments in
outgoing messages always having MIME type application/octet-stream
because Claws doesn't know where to look, instead complaining:

/nix/store/...-claws-mail-3.11.1/etc/mime.types: fopen: No such file or directory

Moreover, Claws relies on incoming MIME types for knowing when e.g. to
display an attached image, so sending application/octet-stream
unnecessarily is bad.

Also turns on `enableParallelBuilding`.

Tested against release-15.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9915
base-commit: f1733ab582b20221eaae719b743ce2e8d2f4c5bf
