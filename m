From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Tue, 19 Jan 2021 01:16:20 +0000
Message-ID: <83149.c762540899@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-762540899
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... not really sure what to make of this error. I'm not able to reproduce it.

To try and reproduce, I cloned my branch of nixpkgs, changed `NIXPKGS` to point to it, then built `imagemagick`, `imagemagick7`, `imagemagick7_light`, and `imagemagick_light`. All built successfully. I also checked the outputs, and the list of features compiled in matched what I would expect. E.g. lqr for the non-light builds, and no lqr for the light builds.

It's worth noting I'm only on x86-64. Perhaps the bot built it on another arch?

I thought there might be a test in nixos/tests, but I'm not seeing anything.

@SuperSandro2000 any idea how to reproduce this error?
