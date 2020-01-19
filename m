From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Sun, 19 Jan 2020 03:40:16 +0000
Message-ID: <77952.c575963656@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-575963656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so the above link is about `moby`, which is like a container abstraction thing, the `os` parameter doesn't matter for Docker since Docker can be installed on all operating systems. The `architecture` parameter does matter for Docker, as I believe it needs to be the same between the linux binaries within docker and the architecture docker runs on. But anyways, this doesn't seem relevant for this PR, docker builds linux containers, and that's what this PR restricts it to.

I initially confused hostPlatform and buildPlatform, I switched it around so that it's correct.
