From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Thu, 11 Apr 2019 09:39:21 +0000
Message-ID: <55179.c482044072@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#issuecomment-482044072
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 11 avril 2019 09:39:06 GMT+02:00, Joe Hermaszewski <notifications@github.com> a écrit :
>Just checking, but did anyone (@benley, @danbst) take a look at the
>link I posted: https://github.com/ibuildthecloud/systemd-docker as well
>as the linked discussions moby/moby#6791 and
>https://groups.google.com/forum/#!topic/coreos-dev/wf7G6rA7Bf4/discussion
>
>It's not really my area, but I couldn't see any handling of this edge
>case in this PR
>
>>The short of it is that systemd does not actually supervise the Docker
>container but instead the Docker client. This makes systemd incapable
>of reliably managing Docker containers without hitting a bunch of
>really odd situations.
>
>--
>You are receiving this because you are subscribed to this thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/55179#issuecomment-482003518

If you want to avoid ugly unit files you can use a daemon-less container runtime like rkt or podman. I would be more in favor of podman as it should be compatible with all docker CLI flags and is more active than rkt.

Daemon-less mean the CLI is forking as the container so if you kill it for example you kill the container.
--
Paul TREHIOU
