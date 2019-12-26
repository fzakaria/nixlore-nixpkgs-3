From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Thu, 26 Dec 2019 14:35:21 +0000
Message-ID: <76444.c569068594@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-569068594
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also thought about that and assumed they were added for good reason.   
The `docker rm` commands also seem kind of redundant because it uses `docker run --rm`.

I the author didn't include a comment on these parameters in their commit message or PR unfortunately but they do mention that reload isn't implemented because docker containers might not respond well to some kill signals (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-containers.nix#L192), so maybe `docker stop` is a safer way of stopping them?

@benley
