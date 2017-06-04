From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Unwrap Qt 5 packages
Date: Sun, 04 Jun 2017 23:17:30 +0000
Message-ID: <26336.c306074038@nixpkgs.nixlore.dev>
In-Reply-To: <26336@nixpkgs.nixlore.dev>
References: <26336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26336#issuecomment-306074038
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does that mean exactly? Some apps must be launched through a .desktop file? Simply typing the command name in a shell wont work?

It means that `nix-build -A foo; ./result/bin/foo` may not work. `nix-env -iA foo; foo` will always work. I am taking steps to see that `nix-shell -p foo` also works.
