From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: example value for fileSystems is incorrect
Date: Fri, 23 Sep 2016 03:12:43 +0000
Message-ID: <18865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18865
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search for "fileSystems" in https://nixos.org/nixos/options.html

The example value is `{ / = { device = "/dev/hda1"; }; /bigdisk = { label = "bigdisk"; }; /data = { device = "/dev/hda2"; fsType = "ext3"; options = [ "data=journal" ]; }; }`

However a path cannot be used as an attribute name which means the above is a syntax error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18865
