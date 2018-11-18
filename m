From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Sun, 18 Nov 2018 21:01:27 +0000
Message-ID: <50407.c439725492@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439725492
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest that the versions of dependencies used by numpy/scipy derivations (by default) should exactly match the versions used in binary builds done by numpy/scipy communities.

With my OpenBLAS package maintainer hat on, I have no problem keeping around older versions for as long as they are used by current packages. My only cautionary note would be: this will make it more difficult to mix-and-match packages, since they might depend on different OpenBLAS versions. That won't be a problem for frameworks like numpy, but it may be a problem if we see many small libraries pinning versions. I don't think that potential problem is severe enough to forbid pinning, however.
