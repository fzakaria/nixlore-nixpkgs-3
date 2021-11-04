From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 04 Nov 2021 09:22:52 +0000
Message-ID: <9415.c960583308@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-960583308
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @timjrd!

Thanks a lot for the suggestions. In the end I kind of got that semi-working by playing with `LD_PRELOAD` and copying a bunch of other libraries into the shim. However I ended up mixing glibc's and not feeling super comfy about the safety of what I was doing. I've also played a lot with trying to make this PR work, but I did not manage to: https://github.com/matthewbauer/nix-bundle/pull/76

In the end sadly I've conceded and replicated my build environment in a Docker image and I'm using `linuxdeployqt` to assemble the AppImage inside it. It's sad however to have the build environment duplicated, so maybe at some point I will give `nix-bundle` another try.
