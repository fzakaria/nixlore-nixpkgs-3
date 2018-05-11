From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Fri, 11 May 2018 05:01:52 +0000
Message-ID: <40228.c388260326@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-388260326
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I did a very time consuming bisect and found the error commit to be 3027bca02aa2ab50393cb9a8924ad73284d2700b which bumped the binutils to 2.30.

Since this PR fixes the build of dmd and the problem with binutils doesn't exist on 18.03 I remove the WIP label and consider it ready to be merged as it also improves the situation on master.

This should be cherry picked to 18.03 too to update the packages.
