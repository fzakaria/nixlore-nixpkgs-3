From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Wed, 12 Sep 2018 10:47:50 +0000
Message-ID: <46534.c420602503@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-420602503
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I understand the constrains and the extra maintenance burden for our derivation, however i have to admit that building docker images on macOS is one of my daily jobs in developer land. Our developers at holidaycheck have to run a remote builder e.g. lnl7/nix-docker to use dockerTools daily. Latter has limited resources on macOS with Docker4Mac. I would like to ditch DockerForMac if we could get binary cached cross compiled glibc and gcc packages. Thus dockerTools will be closer to nix and lesser dependent on docker4mac. Developers writing jvm/nodejs/haskell services at our place really have more concerns than maintaining docker4mac's glitches just to build images. I admit most of the time those images are built through a linux-baked pipeline, but people writing dockerTools-Expression need to test them upfront.
