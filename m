From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: new package
Date: Sun, 15 Jun 2014 23:02:56 +0000
Message-ID: <2955.c46130917@nixpkgs.nixlore.dev>
In-Reply-To: <2955@nixpkgs.nixlore.dev>
References: <2955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2955#issuecomment-46130917
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Given the lack of popular/official versioning support, I figured it would be best to use the official binaries. I've changed my mind though, as I recently found that the consul devs are using [godep](https://github.com/tools/godep) to lock their dependencies. For projects that don't use godep, I think I'll try to write a utility that will lock dependency versions to the nearest in time to a user specified date (most likely a release announcement), and then I'll add a new fetcher to nixpkgs - something like `godepGet`.

I'll see if I can hack that out real quick, so we might as well hold off on merging this.
