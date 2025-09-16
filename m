From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Tue, 16 Sep 2025 13:14:45 +0000
Message-ID: <75951.c3298721800@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-3298721800
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worked well for me is to change this line:

https://github.com/NixOS/nixpkgs/blob/e762586fba363ce93bf0e4f549e6d44c024dd71e/nixos/modules/virtualisation/nixos-containers.nix#L193

From `--notify-ready=yes` to `--notify-ready=no`. This will then run the post start script immediately after the container init process is started. Unless you have complicated inter-dependency between containers / services, I would argue this is almost always the better choice.
