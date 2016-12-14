From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Wed, 14 Dec 2016 12:14:33 +0000
Message-ID: <21125.c267019423@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-267019423
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is docker related issue, not kubernetes?

On Wed, Dec 14, 2016, 1:07 PM Maarten Hoogendoorn <notifications@github.com>
wrote:

> One problem is that the generated docker image is not valid.
>
> I'm getting the following error when the docker daemon starts:
>
> [    9.708936] dockerd[1230]: time="2016-12-14T12:01:32.822686391Z" level=info msg="libcontainerd: new containerd process, pid: 1238"
> [    9.805169] dockerd[1230]: time="2016-12-14T12:01:32.919309844Z" level=warning msg="devmapper: Usage of loopback devices is strongly discouraged for production use. Please use `--storage-opt dm.thinpooldev` or use `man docker` to refer to dm.thinpooldev section."
> [    9.839039] dockerd[1230]: time="2016-12-14T12:01:32.953487093Z" level=warning msg="devmapper: Base device already exists and has filesystem xfs on it. User specified filesystem  will be ignored."
> [    9.850956] dockerd[1230]: time="2016-12-14T12:01:32.965431349Z" level=info msg="[graphdriver] using prior storage driver \"devicemapper\""
> [    9.917129] dockerd[1230]: time="2016-12-14T12:01:33.030317808Z" level=fatal msg="Error starting daemon: layer does not exist"
>
> After deleting /var/lib/docker, I can successfully start docker.service
> again. /cc @offlinehacker <https://github.com/offlinehacker> @domenkozar
> <https://github.com/domenkozar>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-267018179>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAjvSwWJv0tVTpph5EVZAAGjehNYPZD6ks5rH9wIgaJpZM4LLylv>
> .
>
