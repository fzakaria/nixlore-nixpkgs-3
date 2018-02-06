From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 9.2.0 -> 12.2.2
Date: Tue, 06 Feb 2018 14:13:20 +0000
Message-ID: <33894.c363433879@nixpkgs.nixlore.dev>
In-Reply-To: <33894@nixpkgs.nixlore.dev>
References: <33894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33894#issuecomment-363433879
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @vcunat  @Mic92 

Ok guys, problems fixed.


- The build reciep for Ceph has been entirely switched to CMake. It greatly simplified the build process.
- External dependencies to boost and RocksDB are enforced.
- This pull request requires #34662 and #34661 to be merged
- Ceph is now built with RocksDB as default backend
- Ceph now has its own python environment, avoiding ugly hack to get its python tool / doc generation working.
- Every output is separated correctly
