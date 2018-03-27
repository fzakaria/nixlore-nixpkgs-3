From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Tue, 27 Mar 2018 03:20:49 +0000
Message-ID: <21471.c376383975@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-376383975
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.cross` and `crossSystem are already sufficiently purged!


The first thing to do is just make all `targetPrefix`es unconditional, and also `--target` for compilers that might use it. Then start passing `--build` and `--host` to everything else. @lheckemann found a safer alternative for that second step.
