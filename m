From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] really check requiredKernelConfig
Date: Thu, 19 Sep 2019 08:54:32 +0000
Message-ID: <69013.c533035368@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013#issuecomment-533035368
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a commit that kinda reverts to the current behavior, i.e., it only runs the check when the kernel is built with no `features` set, aka when built with linuxManualConfig. This way, the extra penalty should only concern few people.

Another aspect (regardless of the implementation) is that I wanted a way to decouple the check from the build. For instance in nixops, I want to check if guest kernels have VIRTIO without rebuilding their kernels.
