From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 17:33:19 +0000
Message-ID: <2821.c46094261@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46094261
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `mutableUsers=false`, if you change the uid in configuration.nix, it doesn't change every uid on the associated filesystems. This means the state given given by install->x.uid=1->x.uid=2 is not the same as install->x.uid=2, i.e. `mutableUsers=false` is not declarative, and, since there's state in two places, the NixOS configuration and the filesystem, not modular either.
The methods I've proposed designate one place, either on disc (1,3) or in NixOS's configuration (2,4), as the primary location. Methods 1 and 2 don't ensure that the filesystem and NixOS are synchronized, and thus are non-modular. Methods 3 and 4 do ensure this, by making things break if they get out of sync. Method 3 is under-permissive by default while method 4 is over-permissive by default.
