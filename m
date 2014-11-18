From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Tue, 18 Nov 2014 09:21:24 +0000
Message-ID: <5021.c63442166@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63442166
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all,

> nix.proxy is only intended to set the proxy used by the Nix daemon.

So, right now, i'm using a kind of workaround to set my proxy env variables, am I right?

Because, these variables are exported in the /etc/profile (through a source to a file #hash-set-environment referencing those) thus exposing those variables to every user.

> We may want to introduce a more general networking.proxy or something like that.

Yes, I like that name, I created a network.nix for that and use it to define the proxy and the network attributes.

But I do not see how this will not clash with the previous `nix.proxy`?

What am I missing?

Cheers,
