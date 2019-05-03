From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Fri, 03 May 2019 10:30:35 +0000
Message-ID: <60539.c489052699@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-489052699
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... IMHO we should not build `solc`'s internal components as shared library, as this is not a supported way to use the compiler.

But if you want, we can keep building shared library by default for now. Then we can make `web3` use `solc`'s standard JSON interface instead of using C FFI. This solution can also make the solidity compilation feature in `web3` available in other distros. What do you think? (I can try to implement this if you want)
