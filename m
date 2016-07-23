From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Sat, 23 Jul 2016 14:27:41 +0000
Message-ID: <6221.c234721001@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-234721001
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so to do this we want to:
- remove stdenv.glibc
- add stdenv.libc
- do a gigantic rename

This shouldn't cause rebuilds.

Then, on Darwin, ongoing:
- fix packages that need glibc with "feature packages"

These can be found by compiling with uclibc as well methinks.

Right?
