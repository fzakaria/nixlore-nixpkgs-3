From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Thu, 03 Mar 2016 13:45:31 +0000
Message-ID: <12770.c191765560@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-191765560
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did look at `mvn2nix`. The issue with building everything from source in the Java/Maven space is that there is a massive number of cyclic dependencies just to even get Maven going.
I suspect (although this is purely an educated guess) that at some point ancient versions of Maven plugins were built using Ant. I say this because essentially every Maven plugin has a dependency chain that eventually ends in a cycle. The only good explanation I can come up with is that these very old dependencies forming the cycle were built using Ant once upon a time and to avoid Ant, things have been modified to depend on binary files.

To be fair, I was expecting all of this to be much less work that it has turned out to be. However, once all the Maven plugins have been completed, building libraries should be trivial.
