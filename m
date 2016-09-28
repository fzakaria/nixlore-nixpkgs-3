From: "tboettch" <tboettch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Wed, 28 Sep 2016 14:37:55 +0000
Message-ID: <19024.c250185744@nixpkgs.nixlore.dev>
In-Reply-To: <19024@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#issuecomment-250185744
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to build your branch locally (same issue as Travis) but reviewing the diff it looks like it rolls back the work I did on #18896 to remove redundancy between image layers? I posted a simple test case on that PR; could you check to see if glibc is still being properly omitted from the second layer inside the image tarball?

I'm not especially attached to the implementation I used in that PR (I'm a bit of Bash amateur) but the de-duplication feature is reasonably important to me.
