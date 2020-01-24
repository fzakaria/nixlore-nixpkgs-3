From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: add missing kubelet dependency for container systemd services
Date: Fri, 24 Jan 2020 08:35:50 +0000
Message-ID: <78313.c578039568@nixpkgs.nixlore.dev>
In-Reply-To: <78313@nixpkgs.nixlore.dev>
References: <78313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78313#issuecomment-578039568
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you like to load all images in one go?
I think it would be nicer to let each container associated systemd service manage its own image. Suppose you are running several images and you want to update only one image: all containers would be restarted since they all depend on the same systemd service (the one in charge of loading images). However, if each container systemd service is in charge of loading the image it uses, when you update an image, only this container will be impacted.

Also, I think it would be easier to add a `execPreStart` in this module than creating a new module;)
