From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: init at 0.29.0
Date: Mon, 26 Aug 2019 13:12:56 +0000
Message-ID: <63725.c524854968@nixpkgs.nixlore.dev>
In-Reply-To: <63725@nixpkgs.nixlore.dev>
References: <63725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63725#issuecomment-524854968
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like a trial an error procedure is made to check if a bump is needed.

That's exactly how it was done, so your explanation clears that up. I'll update the comment in there.

> As long as the compiler specs passes and the std passes with the new compiler then the behavior should be good enough.

Yeah, that's the problem. It doesn't. We're pretty close but not quite there. It basically has to do path assumptions in the specs that fail when we build using nix.


 Ideally, the progress of the compiler should be guaranteed (ie: the new compiler can build itself again).
