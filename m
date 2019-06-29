From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: llvm 7 fails to build on `staging-next`
Date: Sat, 29 Jun 2019 18:18:30 +0000
Message-ID: <56245.c506977056@nixpkgs.nixlore.dev>
In-Reply-To: <56245@nixpkgs.nixlore.dev>
References: <56245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56245#issuecomment-506977056
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This same tests fails for llvm8 on these machines. According to LebedevRI in #llvm on OFTC, llvm assumes libpfm knows how to measure cycle counters for each CPU. On this machine, it evidently doesn't know how. I'm giving it a go with enablePFM set to false.
