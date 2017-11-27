From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject: fails downloading resolver
Date: Mon, 27 Nov 2017 19:20:03 +0000
Message-ID: <32005.c347295307@nixpkgs.nixlore.dev>
In-Reply-To: <32005@nixpkgs.nixlore.dev>
References: <32005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32005#issuecomment-347295307
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I bet Stack's build plan is 100% deterministic ...

Unfortunately, `stack`'s build plan is not 100% deterministic due to the wonders of destructive editing  on Hackage. New revisions of a published package can modify the version constraints on dependencies and therefore affect the set of packages required for the build.
