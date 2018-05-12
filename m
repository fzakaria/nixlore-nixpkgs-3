From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Sat, 12 May 2018 10:26:22 +0000
Message-ID: <40228.c388545610@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-388545610
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also opened https://github.com/NixOS/nixpkgs/issues/40397 for the binutils problem.

While testing I saw that the ldc package can't compile if there is no gcc installed. I fixed this by wrapping the ldc2 binary like it was already done with the dmd binary.

Because the other remaining issues are outside the scope of this PR and this PR fixes the build problems on master, this can now be finally merged as it improves the current situation.
