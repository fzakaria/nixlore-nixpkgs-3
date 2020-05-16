From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonPackages.pwntools` needs cross-compiled version of `binutils`
Date: Sat, 16 May 2020 23:09:02 +0000
Message-ID: <87978.c629717675@nixpkgs.nixlore.dev>
In-Reply-To: <87978@nixpkgs.nixlore.dev>
References: <87978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87978#issuecomment-629717675
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the `pwntools` code raising this error: https://github.com/Gallopsled/pwntools/blob/dev/pwnlib/asm.py#L140-L205 .
It's expecting `aarch64-linux-gnu-as`, which is not present.

I spent some time fiddling around [Cross Compiling](https://nixos.wiki/wiki/Cross_Compiling) without being able to get a derivation working, so I am not sure it's the right way to go...
