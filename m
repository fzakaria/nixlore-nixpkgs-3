From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Thu, 06 Sep 2018 11:06:06 +0000
Message-ID: <45933.c419054852@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-419054852
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What distinguishes a plain derivation from one what has been built using a utility function like this? Is it that `passthru` is an attribute given to `mkDerivation`, but that it isn't stored on the underlying derivation object?

Yes. `stdenv.mkDerivation attrs == extendDerivation a passthru (derivation someOfTheAttrs) ~= (derivation someOfTheAttrs) // passthru` (where `passthru` is `attrs.passthru` and some other stuff like e.g. `overrideAttrs`).
