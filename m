From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Sat, 28 Dec 2019 22:06:56 +0000
Message-ID: <76480.c569454748@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569454748
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docker-containers` doesn't use the dockerd to start the containers on boot, it uses systemd services. Using Docker's terminology for it would be a bit confusing.  
Same goes for restart policies, those are systemd's too (see #76479).

I think @danbst's suggestion is what we should go with, it's unambiguous and matches what nixos-containers use.
