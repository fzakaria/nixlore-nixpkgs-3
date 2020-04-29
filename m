From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 14:51:04 +0000
Message-ID: <52457.c621262029@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621262029
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What causes a problem for you. 

The moc-compiler has its own parser et.c. so is completely independent from $CXX AFAIK. What we do is to pass all include flags explicitly, as found using pkg-config. Which works on CentOS but not in Nix.
Actually, this applies in general for us as our internal packages are quite big, so we want to cherry-pick from buildInputs using things like pkg-config only the necessary bits for each library. I haven't managed (yet) to provide an unwrapped gcc with a standard environment, but that's the goal.
