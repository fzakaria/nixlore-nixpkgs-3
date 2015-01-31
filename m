From: "cryptism" <cryptism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Sat, 31 Jan 2015 12:08:27 +0000
Message-ID: <3542.c72315393@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-72315393
X-GitHub-Login: cryptism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into the same problem and just calling `nixos-rebuild` doesn't seem to work, as it appears to create a new build, and since the current build has not been purged it keeps the entry, thereby always leaving you with a minimum of two generations.
