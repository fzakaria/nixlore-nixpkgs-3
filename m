From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Mon, 12 Aug 2019 01:31:59 +0000
Message-ID: <66444.c520279274@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-520279274
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the patch file has been edited to remove the addition of binary
blobs (that cannot be applied).

I believe this is because `patchPhase` in `setup.sh` uses `patch` and only `git apply` can do binary.
It's kinda undesirable to have really large patches like this in nixpkgs. 
Perhaps we could fetch the patches and in `postPatch` use `git apply`?
You'd have to use a git repo though, fetched with `fetchgit` and using `leaveDotGit`.

Also, is it possible these binary blobs were important?

If doing that proves too difficult, maybe we can upload it somewhere else.
