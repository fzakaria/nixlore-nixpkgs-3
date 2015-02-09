From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 15:04:59 +0000
Message-ID: <6166.c73523093@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73523093
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why we need to wait. In principle, combining the changes obfuscates where breakages come from and adds an extra level of indirection. In practice, staging (and stdenv-updates, which we got rid of for a reason and then revived it not a few months later) actually delays changes getting in, both because there is no clear point at which we can say "yes, we're done, let's merge" and because things break on top of each other and no one person is responsible. Unless you're proposing something that changes the situation as it's been for years, why should I think things will suddenly be different now?

And what consensus?

And, again, what is hurt by going this route? The binaries will be available before any merge to master, the jobs will be tested before any merge to master.
