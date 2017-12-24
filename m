From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.23.1 -> 0.24.1
Date: Sun, 24 Dec 2017 16:58:35 +0000
Message-ID: <33029.c353794244@nixpkgs.nixlore.dev>
In-Reply-To: <33029@nixpkgs.nixlore.dev>
References: <33029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33029#issuecomment-353794244
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it should build on darwin.
It seems like a llvm issue which causes `darwin_x86_64`'s prebuilt binary not working correctly.
upstream discussion is here: https://github.com/crystal-lang/crystal/issues/4719

I just took crystal maintainer's latest suggestion in `https://github.com/Homebrew/homebrew-core/pull/22091` (suggests to add `--no-debug` to crystal flags) and force updated this pr.

@grahamc could you please tell @GrahamcOfBorg to try again? thank you very much
