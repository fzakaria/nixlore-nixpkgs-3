From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Wed, 02 Nov 2016 04:52:59 +0000
Message-ID: <20072.c257772259@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-257772259
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting and also kind of scary, since it's sort of IFD-equivalent that runs builds during evaluation (but also has some recursive nix flavors I think?). In particular, I don't think this will work with sandboxed builds on either platform, and in its current form feels like a bit of a violation of the Nix build model.

I'd be inclined to shift this sort of effort towards first-class support for this type of functionality via https://github.com/NixOS/nix/issues/520.

cc @edolstra @shlevy
