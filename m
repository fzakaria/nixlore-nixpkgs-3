From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Tue, 07 Jan 2020 03:59:12 +0000
Message-ID: <76973.c571422943@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571422943
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning is right.

So a fix could be to use `-J/build/ldc-${version}-src` but I find the hardcoded /build quite ugly.
The path doesn't need to be in /build but I put it there to make sure it's not a file used by some other process.
Switching from /build to /tmp or whatever is for this reason not a good solution.
