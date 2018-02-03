From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 18:58:33 +0000
Message-ID: <33069.c362844987@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362844987
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add `-f /path/to/nixpkgs`, otherwise `nix-shell` will use `NIX_PATH` which is usually managed by `nix-channel`, possibly `nixos-17.10` when it still worked, instead of your local checkout of `nixpkgs`.
