From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Tue, 25 Jun 2019 17:18:45 +0000
Message-ID: <63578.c505539681@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-505539681
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of doing both—disabling `nix-optimise` in `container-config.nix` is the cleanest solution for the most common (?) case of NixOS containers in NixOS hosts, but making the service conditional on the writability of `/nix/var/nix/daemon-socket` also safeguards against less common cases like, say, a NixOS container running on a host that isn't NixOS but that does have a Nix store that it shares with the container.
