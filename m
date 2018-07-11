From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Wed, 11 Jul 2018 16:11:40 +0000
Message-ID: <43300.c404226403@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#issuecomment-404226403
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I personally don't mind multiple outputs, but I do think it's important that we have it so generic-builder and ghc with generic-builder can find them exactly one way. Whether we do that with multiple outputs, or shim derivations I guess doesn't matter as much on that front as long as GHC-without-libraries has its own output / shim derivation. Put another way, the `-B` for GHC should give it a thing without libraries.
