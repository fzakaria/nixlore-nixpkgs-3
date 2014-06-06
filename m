From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chore: change uses of sed in scripts to ${gnused}/bin/sed
Date: Fri, 06 Jun 2014 23:03:24 +0000
Message-ID: <2853.c45392499@nixpkgs.nixlore.dev>
In-Reply-To: <2853@nixpkgs.nixlore.dev>
References: <2853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2853#issuecomment-45392499
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnused is what you get with a naked "sed" in a Linux stdenv. And there is also substituteInPlace, which is implemented in bash. Both ways seems to be accepted, as both are provided by stdenv (at least on Linux...).

I've heard on several occasions that there is a need for a more pure stdenv for non-Linux platforms. I think that is a better solution than to start using ${gnused}/bin/sed and so on for the packages that are supposed to be provided by the stdenv.
