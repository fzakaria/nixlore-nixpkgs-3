From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Thu, 27 Jun 2019 13:47:05 +0000
Message-ID: <38808.c506353238@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-506353238
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak Do you still observe issues with nix 2.2?

With the above backport to `2.0.4` I highlight some of the commits that solved this issue for me (but that's concerning the RAM of the _source_ machine I run `nixops` on, not of the target machines I deploy to; for those there are some other fixes in the history and the target machines must also be running nix 2.2).

Related: Asking whether people still observe problems in https://github.com/NixOS/nix/issues/1681#issuecomment-506352361
