From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Sat, 19 May 2018 21:26:57 +0000
Message-ID: <40228.c390433775@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-390433775
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the linking problem.
It's because of of a changed/broken strip in binutils 2.30.

Since it is better anyway not to strip the dmd package I put a dontStrip = true into the package which fixes the problem immediately. See also https://github.com/NixOS/nixpkgs/issues/40397#issuecomment-390394317.

This means that the only thing left is to merge nix 2.0.2 into release-18.03. See https://github.com/NixOS/nixpkgs/pull/40652.
