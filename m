From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Thu, 24 Dec 2015 17:56:37 +0000
Message-ID: <11915.c167141677@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-167141677
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin So you would think building `libnative-platform` was easy.
But it uses gradle to build itself. It includes the gradle-wrapper, which is used if and when gradle is not available (it basically downloads a gradle binary and runs that) but then I have the issue of not having a working `libnative-platform` again.

I feel I am either missing something or looking at a chicken-and-egg-problem.

`libstdc++.so.6` is part of `gcc`, is it not?
I guess it would be a horrible idea to define that as a `gradle` dependency?! :) Would it even solve my issue?
