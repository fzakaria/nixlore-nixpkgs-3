From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: get-version-suffix script returns bad version given current tag structure
Date: Fri, 07 Jul 2017 21:23:45 +0000
Message-ID: <27226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27226
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the [get-version-suffix script](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/get-version-suffix) uses `git describe` to figure out the version of a nixpkgs checkout. When I run that on my clone, it tells me that I'm on `16.09-beta-18942-gdd3f2e648a-dirty`.

I think that's because the 17.03 tag in nixpkgs is forked off from the rest of history and never made it back into master. The answer is probably just to `git merge` it back but there might be smarter logic that could fix this in a better way.

cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27226
