From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-music-kontrollers.synthpod: unstable-2021-10-22 -> 0.1.6715
Date: Sat, 19 Dec 2026 10:01:20 +0000
Message-ID: <603127.c7865053695@nixpkgs.nixlore.dev>
In-Reply-To: <603127@nixpkgs.nixlore.dev>
References: <603127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603127#issuecomment-7865053695
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks okay to me, but why are we no longer using the generic builder?

Because the generic builder uses a tarball source with fetchurl, and we switched to the git source that is currently being maintained, which doesn't offer tarballs. mephisto also doesn't use the generic builder, so there's precedent. I decided to modernize it while at it, and moving it to by-name later is easier if the maintainer decides to do it.
