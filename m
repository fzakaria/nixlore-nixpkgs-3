From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Mon, 16 Oct 2017 11:52:02 +0000
Message-ID: <30397.c336863798@nixpkgs.nixlore.dev>
In-Reply-To: <30397@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336863798
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think adding a separate command is the way to go, because then we would need to tell people to install a separate package just to get some trivial bits of info that Nix can easily provide. (E.g. why run `nix-build` several times when you can just print the value of `settings.sandboxMode`.)

IMHO it would be better to expand the output of `nix-store --version -v`.
