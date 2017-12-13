From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Wed, 13 Dec 2017 20:34:01 +0000
Message-ID: <32516.c351513808@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-351513808
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine building the `cardano-sl` node from source is definitely possible. In fact that is how I did it on my NixOS laptop.

Building the Daedalus wallet from source is going to be a significant effort because it will require tooling improvements to whatever method is used to build the nodejs project. I've built node projects with `nixfromnpm` successfully but it required a significant amount of hand-editing of the generated code. The generated package set is also not defined as a fixpoint so overriding a package means overriding any package that depends on it and replacing the dependency with the overridden one.

In short: building cardano-sl from source is no problem and packaging the Daedalus app as a binary package will be just fine.
