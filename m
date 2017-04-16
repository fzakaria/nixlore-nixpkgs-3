From: "b123400" <b123400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost: init at 0.11.9
Date: Sun, 16 Apr 2017 20:16:46 +0000
Message-ID: <24936.c294371852@nixpkgs.nixlore.dev>
In-Reply-To: <24936@nixpkgs.nixlore.dev>
References: <24936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24936#issuecomment-294371852
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let me try to add it via node-packages.json. I thought it is ok because I saw [pump.io](https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/web-apps/pump.io) is doing something similar.

By the way, I think adding the module alone is not enough to make it usable. The ghost package only comes with the core part, it does not include any theme and the admin panel. To make it work, I have to run `grunt init` at the package level, what is the best practice of doing that? A new nix derivation that points to the generated node module, with a `buildPhase`?
