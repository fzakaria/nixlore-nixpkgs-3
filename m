From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Tue, 16 Aug 2016 02:45:33 +0000
Message-ID: <17768.c239987183@nixpkgs.nixlore.dev>
In-Reply-To: <17768@nixpkgs.nixlore.dev>
References: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768#issuecomment-239987183
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing NixOS now works from a Ubuntu host (using --closure).

So basically, on the target machine, you would install nix, `nix-copy-closure` the appropriate system closure to the Ubuntu machine, mount the target root filesystem, and run `nixos-install`? But why wouldn't nix be able to build a system closure with a `configuration.nix` on the Ubuntu machine?
