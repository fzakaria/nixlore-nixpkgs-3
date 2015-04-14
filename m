From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 11:28:55 +0000
Message-ID: <7272.c92776019@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92776019
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Right, but you have the luxury of fetching Hydra from github, always from the same location.

I think the problem here is that the location of my Hydra checkout depends on whether I'm building from my laptop (the default) or from my server (explicitly overriding the location). This used to work, but with the changes from #6794 it doesn't work anymore.

Note that I'm sometimes building Hydra with custom changes. In particular, I just want to modify my git checkout locally, push my changes to my server and have everything just work out transparently.

I don't have (nor do I wish to have) a (private or public) Hydra git repository accessible from both my laptop and home server, as it would either be more insecure, or I'd have to manually be specifying the git rev and hashes all the time. I just want to be able to build from local checkouts...
