From: "calmh" <calmh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 18:37:30 +0000
Message-ID: <10952.c159022710@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159022710
X-GitHub-Login: calmh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. The stuff under Godeps is indeed vendored deps; build against those if you like, or some other source or version of them as you like. :) We obviously test with what we bundle, hence the bundling.

The stuff in lib, including lib/protocol, is not vendored but part of the repo. So this is the "primary" source for anything in there. There is an external repo for the protocol for historical reasons, which I was reminded to update now, but it's a mirror of syncthing/lib/protocol, not the other way around.

If you don't use the build.go script, make sure to tag the resulting binary with it's version and so on correctly in the same way that the build.go script does.
