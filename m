From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 22 Feb 2019 12:51:47 +0000
Message-ID: <55812.c466386381@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-466386381
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay @FRidh , just responded to your review.

I also implemented an idea for how `manylinux1` can be selectively disabled. According to PEP 513 you signal whether it's supported by creating a module called `_manylinux` as part of the Python environment. I moved the place where this happens from being baked into the Python builds (in `cpython/2.7/default.nix` etc.) and instead happens in the builder (specifically in `wrapper.nix`). Thus `manylinux1` support is a property of the Python *environment*, which I think makes more sense anyway.
