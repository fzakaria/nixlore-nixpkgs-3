From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Tue, 30 Jan 2018 22:27:58 +0000
Message-ID: <31876.c361756212@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#issuecomment-361756212
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build it without sandboxing but the binary crashes with: "Invalid OpenGL context.
Either something is completely broken in your OpenGL setup (can you run any OpenGL application?), or you found a bug." (on mint linux/nix). I'll give it a try on NixOS later to check if I can run it there.

The problem with the sandbox is that a build process on nix should not download things. A better way to solve this would be to let nix download yaehmop and patch the cmake file to pick the version from the nix store (see e.g. https://github.com/NixOS/nixpkgs/blob/31637d09413c871b030c021eecf3abcee7c8b160/pkgs/applications/misc/nrsc5/default.nix).
