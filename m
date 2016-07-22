From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: evilwm-1.1.1
Date: Fri, 22 Jul 2016 11:21:00 +0000
Message-ID: <17104.c234519618@nixpkgs.nixlore.dev>
In-Reply-To: <17104@nixpkgs.nixlore.dev>
References: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104#issuecomment-234519618
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the darwin stdenv includes `gnused`, that probably happend with the changes to the stdenv a while back. However I still prefer `substituteInPlace` since it's a little more generic and easier to use with special characters.

@joachifm using `sed -i -e 's/foo/bar' file.txt` would create a `file.txt-e` backup file.
