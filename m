From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go build seems to operate entirely in its $out directory, preventing debugging
Date: Thu, 19 Feb 2015 19:56:44 +0000
Message-ID: <6462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6462
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the build fails (as it is for me), I typically run with `-K` and then poke around the build directory. Unfortunately, it has nothing in it, because I think most of the work happens in `$out`, which gets cleared out on a failed build regardless of `-K`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6462
