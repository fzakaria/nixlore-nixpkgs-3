From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Sat, 28 Dec 2019 15:14:58 +0000
Message-ID: <76480.c569425109@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569425109
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker makes a distinction between container creation and container start, so an option called `enableOnBoot` is ambiguous. I'd go with `startOnBoot`.

Docker natively supports starting containers on boot via [`restart=always`](https://docs.docker.com/config/containers/start-containers-automatically/). The fact that this PR does it differently should be documented in the option description.
I do think it's a good choice to avoid exposing docker's `restart` policies. It seems better to split it into more options, e.g. `startOnBoot`, `startOnExit`, `startOnFailure` (no effect if `startOnExit` is `true`).

So I think `startOnBoot` is a more consistent name.

EDIT: the other options I named don't have to be included in this PR necessarily.
