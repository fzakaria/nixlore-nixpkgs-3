From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache for interpreted languages packages
Date: Fri, 22 Feb 2019 22:43:01 +0000
Message-ID: <45849.c466574088@nixpkgs.nixlore.dev>
In-Reply-To: <45849@nixpkgs.nixlore.dev>
References: <45849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45849#issuecomment-466574088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/rfc-steering-committee (I don't know whom to ping about this): is it possible to get some kind of guidance about adding similar larger sets that may be a bit more expensive to some of the resources?

I _suspect_ that the size of outputs will be the most expensive part to these.  So, the approach would be to estimate the size (per one rebuild) and then decide?  Possibly some whole sets might be cheap enough, e.g. if we restrict them via `hydraPlatforms = [ "x86_64-linux" ];`

Well, maybe the size of the JSON for https://nixos.org/nixos/packages.html might be also limiting, but that seems a secondary issue and we can control that set separately if need be.
