From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build useful docker images on OS X (darwin)
Date: Tue, 06 Dec 2016 20:05:06 +0000
Message-ID: <16696.c265257966@nixpkgs.nixlore.dev>
In-Reply-To: <16696@nixpkgs.nixlore.dev>
References: <16696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16696#issuecomment-265257966
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I understand now. dockerTools re-implements `docker build`, rather than using `docker` to build images. This means that it cannot take advantage of things like [Docker Machine](https://docs.docker.com/machine/) to build images.

Even if the PAM thing got sorted out, dockerTools would _still_ not be useful on OS X, because it would produce darwin binaries that couldn't run inside a Linux container.

I still want to use Nix expressions to build Docker images while running on OS X. I still think that's a laudable goal. 

Would it be possible to make something that provides a similar interface to dockerTools, but uses the `docker` executable itself to build the containers, passing along the relevant environment variables (`DOCKER_HOST` primarily)?
