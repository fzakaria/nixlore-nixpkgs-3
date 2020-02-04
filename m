From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Tue, 04 Feb 2020 16:37:42 +0000
Message-ID: <75827.c581998625@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-581998625
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin I was sort of hoping the tensorboard errors would be solved by pytorch 1.4.0. These don't seem like plugin errors (1.3 had some sort of mesh plugin which was breaking tests, documented here https://github.com/NixOS/nixpkgs/pull/75827/files#diff-84b29016f8c93846ea69f3885d709770R215 ). it's been a while since I looked at the broken tensorboard tests -- I did try to bump protobuf and tensorboard in different PRs (which I should probably check in on) but I recall finding out that pytorch actually just uses tensorboard 1.x and I rolled back the nix-protobuf dependency in this PR, so that seems like the next place to investigate. I will be unable to do this.

I haven't run into nccl problems on NixOS -- as you pointed out, likely `USE_SYSTEM_NCCL=true` is breaking the Ubuntu build. Here, I think hoisting a `useSystemNccl ? true` into the build arguments might suffice -- I can't test this functionality, but I'm pushing up an amended commit now.

@danieldk  @jonringer  it looks like `-fpermissive` warnings are not suppressible -- is there an implicit `-Werr` in nix, or do I need to wait until pytorch-1.4.1?
