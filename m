From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 11:56:34 +0000
Message-ID: <18934.c249550054@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249550054
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I am sure there's a counter-example out there somewhere, but in general I don't think emacs packages are as tightly tied to the binaries they need as @peti suggests.

While certainly you could easily end up in a situation where you have, say, the `hindent` binary installed but no actual `hindent` package installed in emacs (or vice versa), I think most emacs packages of that sort simply assume that they will find the executable they're looking for in the path (or complain loudly), so having their installation processes tied together isn't actually necessary---just install the emacs package via `package.el`, install the corresponding binary via `nix`.
