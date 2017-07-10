From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Mon, 10 Jul 2017 07:27:22 +0000
Message-ID: <26924.c314026957@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-314026957
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego If you believe the packaging is done, just contact e.g. Mic92 with a request to merge (I already thought it was good enough to merge earlier).   

The reason Pharo crashes with newer compilers is because newer compilers tend to exploit C semantics, and in particular undefined behavior, better. Pharo programmers used fork without understanding what it does (next to some other out of bounds issue being present). 

So, while many people would traditionally point at the compiler for being wrong with the argument that the old compiler did work, this line of reasoning is false. I *fully* expect the same problems on other platforms, if not today, then tomorrow.

I would not recommend anyone to run anything important on Pharo, because of the referenced bug.

In our packaging it would be nice to have a marker like "known to exhibit nasal daemons for programs with known undefined behavior", but unfortunately I expect that most people in this community would consider such a feature to be too harsh.
