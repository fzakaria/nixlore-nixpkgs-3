From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Mon, 15 Jul 2019 08:30:14 +0000
Message-ID: <64551.c511315224@nixpkgs.nixlore.dev>
In-Reply-To: <64551@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#issuecomment-511315224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I took a deeper look into the other breakages for darwin. From preliminary investigation, it seems the issue is that certain packages are built with `stdlibc++11` vs `stdc++11` and they are mutally exclusive.

IIRC, one of the packages i had to set the cmake flag `CMAKE_CXX_STANDARD 11`, which is probably the culprit.
The fix will probably be something along the lines of using `CFLAGS = lib.optionals stdenv.isDarwn [ "-std=c++11"]`  
Need to do more testing to figure it out
