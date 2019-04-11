From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Thu, 11 Apr 2019 21:38:00 +0000
Message-ID: <55179.c482330971@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#issuecomment-482330971
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just checking, but did anyone (@benley, @danbst) take a look at the link I posted: https://github.com/ibuildthecloud/systemd-docker as well as the linked discussions [moby/moby#6791](https://github.com/moby/moby/issues/6791) and https://groups.google.com/forum/#!topic/coreos-dev/wf7G6rA7Bf4/discussion
> 
> It's not really my area, but I couldn't see any handling of this edge case in this PR
> 
> > The short of it is that systemd does not actually supervise the Docker container but instead the Docker client. This makes systemd incapable of reliably managing Docker containers without hitting a bunch of really odd situations.

Yes, I studied these cases extensively as I was putting this together.  The way this is implemented in NixOS, systemd does not attempt to own the container or the processes within it.  Instead, it just asks docker to run a thing, keeps it in the foreground, and if the container exits then systemd will know because the `docker run` command terminates.  When systemd wants to stop or restart a container, it also just asks docker to do it with `docker stop`.

I would love to swap out the implementation at some point to avoid using the Docker daemon, using runc or podman or something like those, and I did try to build this in a way that would make that possible.
