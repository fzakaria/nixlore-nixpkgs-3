From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Sun, 13 Oct 2019 04:10:21 +0000
Message-ID: <67166.c541384365@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541384365
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this is still hurting my head, but I'm pretty sure our propagation logic is still wrong. Instead of propagating from all inputs, we need to only propagate from some. Rather, all inputs should probably go into `__impureHostDeps` but only some inputs should go into `__propgatedImpureHostDeps`. In particular, anything that's a build tool doesn't need to be propagated further upwards.

But I still don't understand the various dependency types well enough to tease apart which ones get propagated upwards and which don't.
