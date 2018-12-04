From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Tue, 04 Dec 2018 10:19:31 +0000
Message-ID: <49384.c444048152@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-444048152
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat an overload may not only be caused by improper make -j/-l flags but also by test routines. Numerical computing packages such as `arpack`, `openblas`, `scalapack`, etc. run multi-threaded tests, which use all cores in the system by default. 
The only safe, long-term solution to the overload problem is to constrain builds with cgroups?
