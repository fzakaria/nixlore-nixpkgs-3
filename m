From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cracklib: 2.9.6 -> 2.9.7, generate dictionary from wordlists
Date: Tue, 02 Apr 2019 19:55:30 +0000
Message-ID: <56805.c479172276@nixpkgs.nixlore.dev>
In-Reply-To: <56805@nixpkgs.nixlore.dev>
References: <56805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56805#issuecomment-479172276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why it complains about the `.gz` file, the fix seems to work (at least `echo foobar | cracklib-check` complains about the `.gz` file without the fix, but works with it).

That is just due to the way the code is structured:

https://github.com/cracklib/cracklib/blob/a1379d0081e14958b2ada6dcc1fcb7f128e4bd94/src/lib/packlib.c#L96-L106
