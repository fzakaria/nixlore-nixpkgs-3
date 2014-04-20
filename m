From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Sun, 20 Apr 2014 18:40:29 +0000
Message-ID: <2160.c40901635@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-40901635
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: I guess it's difficult to discuss this further while keeping it generic and not discussing specific packages / code. My personal opinion is still that a central repo for "work-in-progress, experiments, completely broken packages" is of little use and is better handled with traditional cooperation via git/github/mailing list (which does not require a central repo).

But I don't really mind if such an experimental repo existed (I don't have to use it). What I mainly reacted to is the idea of moving all packages using requireFile out of nixpkgs and into a separate repo, because that'd make my life more difficult. Fortunately, it seems I don't have to worry about that[1].

If there are specific packages or experiments you would like to get rid of (slowing down your nixpkgs hacking), please send pull-requests for removal and let the nixos community decide.

Btw, I'm curious of what specific things you would like to remove. Right now I can only think of broken packages, for which `meta.broken = true` seems like a good solution. Or?

[1] http://lists.science.uu.nl/pipermail/nix-dev/2014-April/012916.html
