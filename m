From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Thu, 26 May 2016 21:05:58 +0000
Message-ID: <15686.c221994661@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-221994661
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. brew used to apply a big patch to get this to work:
`https://gist.githubusercontent.com/kruton/8951373/raw/a05b4a2d50bbac68e97d4747c1a34b53b9a941c4/openssh-6.5p1-apple-keychain.patch`.

Nowadays it seems they've just dropped it entirely and build against system openssh.

That seems (to me) to be the only sensible thing to do if you want this to work -- but I have no idea how (or if) you could get nix to use one system library (openssh in this case)
