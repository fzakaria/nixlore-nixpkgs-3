From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacemacs packaging (incl. layer support)
Date: Wed, 26 Aug 2015 22:19:51 +0000
Message-ID: <9068.c135194555@nixpkgs.nixlore.dev>
In-Reply-To: <9068@nixpkgs.nixlore.dev>
References: <9068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9068#issuecomment-135194555
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A layer would need to bring its own dependencies, yes.
In the end Emacs needs to see
1. the layers
2. the external program dependencies

I’m pretty sure emacs packages in nixpkgs already do a part of the wrapping, so we need to package each layer to use the right emacs packages and then do any wrapping of stuff the spacemacs layer adds.

The spacemacs derivation then takes a list of layers and wraps emacs with those.
