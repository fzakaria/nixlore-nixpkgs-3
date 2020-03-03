From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Tue, 03 Mar 2020 18:16:20 +0000
Message-ID: <80754.c594092596@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-594092596
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, it shouldn't happen for both darwin->linux as well as linux->darwin and that would only handle one of those. It also seems brittle, the infiix salt is an implementation detail of the ld wrappers.

Perhaps somebody with more knowledge of the cross infrastructure has an idea on how to add this without polluting stdenv/generic with these details. This is kind of the problem I'm running into https://gist.github.com/LnL7/137a46fb81d03aeeeec96017f7a58fc1.
@Ericson2314
