From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack derivation partially broken
Date: Fri, 19 Jan 2018 05:45:01 +0000
Message-ID: <33921.c358872750@nixpkgs.nixlore.dev>
In-Reply-To: <33921@nixpkgs.nixlore.dev>
References: <33921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33921#issuecomment-358872750
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be 32/64 bit handling of integers in fortran. Building `arpack` against `openblasCompat` (the 32bit int version) eliminates the problem (i.e. all of its test pass). The fix to the problem is quite simple but I am not sure what the implications this has for the other derivations that
depend on `arpack`. 

CC @ttuegel
