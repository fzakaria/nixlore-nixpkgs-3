From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Sat, 28 Dec 2019 09:56:59 +0000
Message-ID: <75888.c569403216@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-569403216
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, we then have two issues here:
1. tar fails because `/nix/store` is modified during tar process. This is because files can be added in the /nix/store directory during the tar process.
2. tar fails because some files are transformed to hardlinks during the tar process. This happens when the Nix option `auto-optimize-option` is `true`.

I think #75911 addresses the issue 1 without having to do the hack with the tar return code.

So, I think it could be nice to open another PR to address 2. with your initial solution (by checking the tar return code).

I don't think we can write regression tests for these issues because they are related the Nix environment itself, which we are not controlling in our test frameworks... This is also why I think it's nice to distinguish these two issues in our code base.
