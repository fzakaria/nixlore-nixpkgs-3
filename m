From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 13:59:59 +0000
Message-ID: <32954.c353603491@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353603491
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is enough to just remove the last line of every patch (it points to git version). This could be done via `head -n -1`. I think it is feasible to implement a very small `fetchpatch` that is just like `fetchurl` except it has `postFetch` where it filters out the last line.
