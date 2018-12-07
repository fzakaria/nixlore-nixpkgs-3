From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old Julia versions
Date: Fri, 07 Dec 2018 21:09:04 +0000
Message-ID: <51506.c445366097@nixpkgs.nixlore.dev>
In-Reply-To: <51506@nixpkgs.nixlore.dev>
References: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-445366097
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `julia` → `julia_1` → `julia_10`

Yes.

> `julia_0` → `julia_06` (if the build can be fixed with reasonable effort; please ping me if a PR with a fix exists/ever appears)

Actually, I don't think it makes sense to have a `julia_0` since each 0.x version is incompatible with others.  So just having `julia_06` is fine (for as long as julia 0.6 is kept in nixpkgs).

> drop `julia_07`

Julia 0.7 is essentially equivalent to julia 1.0, except it contains warnings rather than errors for most syntax/methods that worked in julia 0.6.  So the entire point of the release is to aid people in upgrading to julia 1.0.  In this sense, it would be "nice" if `julia_07` were also available in the first release of nixpkgs that defaults to julia 1.0.  But I have no personal stake in this.
