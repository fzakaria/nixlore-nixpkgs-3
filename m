From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Mon, 23 Dec 2019 09:58:32 +0000
Message-ID: <57477.c568426160@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568426160
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `nix-instantiate` is slow for your system, maybe `nixos-rebuild switch --fast` can help here, as it removes extra module evaluation.

Also, it may be that switching nixos-rebuild to Nix 2 can speedup in build-phase (where many small files are built). At least it doesn't block on stdout buffering.
