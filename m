From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo vm: Add cairo as runtime dependency
Date: Sun, 03 Apr 2016 11:22:57 +0000
Message-ID: <14414.c204946503@nixpkgs.nixlore.dev>
In-Reply-To: <14414@nixpkgs.nixlore.dev>
References: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414#issuecomment-204946503
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! The `propagatedBuildInput` idea was a wild guess at how to register Cairo as a runtime dependency and GC root. I have no idea if it actually had any effect. The change I did to make things work was manually modifying the image to look for a hardcoded path into my Nix store.

Could `LD_LIBRARY_PATH` also be a solution here? Or statically linking Cairo?

The ideal would be a solution that does not require image modifications but I don't have any ideas for that.

Just now my goal is to run other people's images and so it is basically okay to do fragile hacks like in my screenshot above. In the future though I may want to distribute my own images with nix and then I would like to know how to do that in a reliable way.
