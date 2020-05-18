From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: expose the neovim-unwrapped manpage
Date: Mon, 18 May 2020 16:44:16 +0000
Message-ID: <87929.c630304675@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929#issuecomment-630304675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see a clean way to only wrap once without another optionalString , I feel like that would clutter up the postBuild .

I disagree that there's no clean way to do it. The problem is that the current way the wrapper function is implemented is of low quality (if you ask me). [I once wrote](https://github.com/doronbehar/nixpkgs/blob/2aacb90748d2cfa1d64a8faf492d0ae4fc889394/pkgs/build-support/neowrap.nix) a generic wrapper Nix function that "compiles" a string which in turn becomes a list of arguments to `wrapProgram`. For Neovim's wrapper function it should be fairly easy to do something similar, it's just a bit hard to dive into the functional programming concept.
