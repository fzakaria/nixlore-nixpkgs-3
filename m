From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Show that we have patches in version?
Date: Mon, 11 Nov 2019 15:35:20 +0000
Message-ID: <73228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73228
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/72178 came the question up how we want to show patches in package versions.

Right now i think we have just the version of the upstream release and it is not visible that we change it with patches.

That might be OK since we don't change the behavior of the package (e.g. adding features) and only fixing security problems or make it usable with Nix in the first place.

debian has the version format `upstream_version[-debian_revision]`. We could adopt that and increment the number every time our patches change. But i actually see no value.

https://www.debian.org/doc/debian-policy/ch-controlfields.html#version

@AMDmi3 do you have a suggestion how to represent distro-specific patches in a version number? Is there a common practice distros use?

cc @worldofpeace 

Related:

- https://github.com/NixOS/nixpkgs/issues/15660
- https://github.com/NixOS/nixpkgs/issues/39392

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73228
