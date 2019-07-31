From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Wed, 31 Jul 2019 14:29:18 +0000
Message-ID: <65001.c516873791@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516873791
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have one more  idea. and I think this is also what the systemd people will tell you as an elegant solution to this problem.

nspawn-containers can be socket-activated. So you create `100` socket units, and the corresponding containers will be started on demand as soon as they receive traffic. this should spread out the startup a bit automatically if you're lucky and dont hit all the containers at the same time. (http://0pointer.de/blog/projects/socket-activated-containers.html)

of course, the service inside has to support socket activation too for this to work. which `nginx` doesn't. but there is a documented work around for that too: http://man7.org/linux/man-pages/man8/systemd-socket-proxyd.8.html

A full example is here, but `s/docker/systemd-nspawn/` https://blog.developer.atlassian.com/docker-systemd-socket-activation/
