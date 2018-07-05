From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Thu, 05 Jul 2018 13:39:47 +0000
Message-ID: <42918.c402725055@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402725055
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took way longer to track down than I'd like to admit. Turns out using openblas for lapack causes the error. Reported upstream here: https://github.com/cvxopt/cvxopt/issues/122

Depending on how fast (and if) upstream fixes the issue I'll backport the fix or switch to liblapack. I'd rather backport the switch though, because IIRC liblapack depends on atlas which takes forever to build.
