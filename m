From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Wed, 23 Sep 2015 16:31:55 +0000
Message-ID: <9978.c142655480@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142655480
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik I think what @jagajaga seems to be getting at is that instead of wrapping the interface to fix the issue maybe you should just add the handling code  (maybe as an option) to either `nix-prefetch-zip` or `nix-prefetch-git` where you give it a URL like `nix-prefetch-zip https://github.com/jagajaga/myPackage/archive/v0.1.tar.gz`

That way is actually simpler to use, and it doesn't add more binaries to the NixOS distribution. Also less code since most of this PR is actually argument parsing code that just passes the arguments on to `nix-prefetch-zip`
