From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Thu, 25 Oct 2018 13:27:32 +0000
Message-ID: <49082.c433050483@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433050483
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alas @Mic92 

I tried adding it to `node-packages` but I don't think it's a smart idea or feasible.  We don't really record version numbers in `node-packages` at the moment, as we mostly use it to ship "standalone nodejs based applications", not as a set of packages that is used as dependencies for other packages.  Both vault and consul need specific versions of npm libraries, not just "any version" so adding it to our global node package set is not a very scalable approach.  the `node-packages` set as currently set up doesn't really seem to be made for this kind of stuff.  I think vendoring the   needed `yarn.nix` file with the `consul` and `vault` package is the easiest way to go ...
