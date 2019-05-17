From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Fri, 17 May 2019 23:02:44 +0000
Message-ID: <60985.c493622571@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-493622571
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a test run on my system (19.03 with these two commits cherry-picked). Also removed adding to `LD_LIBRARY_PATH` from `opengl.nix` - no breakages observed - inclined to merge this :-)

@ambrop72, can you add the commit removing from `LD_LIBRARY_PATH` (plus some changelog entry) to this PR?

It should be safe to backport (only) 73f34cb138a317d3b3b144c381f8598d713484e5 to 19.03, too. cc @samueldr @lheckemann
