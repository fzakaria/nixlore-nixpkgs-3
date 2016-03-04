From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Fri, 04 Mar 2016 22:41:09 +0000
Message-ID: <13667.c192504645@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192504645
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added myself as maintainer, but I have some issues with `configure.ac`, because it thinks that we don't have `gstreamer` (1.x is required, needed for WebM playback), but it's listed as `buildInputs`, can you help me with figuring out what's going there?

Also, `preConfigure` phase doesn't wok with `autoreconfHook` so I've used `prePatch`.
