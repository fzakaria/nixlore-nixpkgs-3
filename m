From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Tue, 04 Dec 2018 00:37:29 +0000
Message-ID: <51297.c443924885@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443924885
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This in turn seems to come from hunspell's `configure.ac` [here](https://github.com/hunspell/hunspell/blob/4ddd8ed5ca6484b930b111aec50c2750a6119a0f/configure.ac#L73). I assume the `-bin` output needs `-ltinfo` but the `-lib` output doesn't, but it still gets included as a dependency anyway.
