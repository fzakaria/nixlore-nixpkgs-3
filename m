From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Tue, 23 May 2017 15:19:25 +0000
Message-ID: <26023.c303432464@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-303432464
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce on my system. Are you sure your user is in the docker group? Can the same user run `docker ps`?

Here's my system details:
```
$ nix-env --version
nix-env (Nix) 1.11.8

sam at crate in /data/docker/plex
$ nixos-version
17.03.1195.4d07c03462 (Gorilla)

sam at crate in /data/docker/plex
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1195.4d07c03462"

sam at crate in /data/docker/plex
$ docker-compose up -d
plex is up-to-date
```
