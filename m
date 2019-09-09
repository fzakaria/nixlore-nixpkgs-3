From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: segfault in simpleTpmPk11 during ssh
Date: Mon, 09 Sep 2019 03:41:24 +0000
Message-ID: <68320.c529288150@nixpkgs.nixlore.dev>
In-Reply-To: <68320@nixpkgs.nixlore.dev>
References: <68320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68320#issuecomment-529288150
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, overriding the trousers package with [this derivation](https://gist.github.com/reanimus/73e2a5c83088e4e822a53110f11021d9) proved to let this work correctly. This builds against 1.1.0 explicitly. The current trousers builds against 1.0.2, but I think the linkage gets mucked when it's loaded into openssh (which builds against 1.1.0).

Either way, bumping the trousers version and making it use 1.1.0 solves the problem. The only changes to the derivation were version number change, hash change, and explicitly setting the source root to "."
