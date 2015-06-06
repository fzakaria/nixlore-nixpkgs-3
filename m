From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: Set modulePath to the path to NixOS modules
Date: Sat, 06 Jun 2015 19:07:09 +0000
Message-ID: <8189.c109638132@nixpkgs.nixlore.dev>
In-Reply-To: <8189@nixpkgs.nixlore.dev>
References: <8189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8189#issuecomment-109638132
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking up [`scopedImport`](https://github.com/NixOS/nix/commit/c273c15cb13bb86420dda1e5341a4e19517532b5) it sort of scares me a bit. I guess it allows importing expressions that contain free variables. Your proposed change would allow me to refer to `modulesPath` without even declaring it as a function parameter in my configuration.nix, right? Scares me a little, but if that's the direction we're heading (and why we added `scopedImport` in the first place), I don't have a problem with it.
