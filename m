From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build non-deterministically
Date: Thu, 13 Aug 2015 11:48:25 +0000
Message-ID: <9212.c130636035@nixpkgs.nixlore.dev>
In-Reply-To: <9212@nixpkgs.nixlore.dev>
References: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-130636035
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now, the best way I see is to really disable parallel building for gcc on the release branch. It will slow down deploying some kind of updates (even security ones), but randomly failing rebuilds seem worse, and I don't fancy spending much time on meddling with `gcc49` build system if it has been fixed in `gcc5`.

On staging/master we'll soon switch to `gcc5` which hopefully won't suffer from that problem, so developing of stdenv changes won't be slowed down, at least.
