From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Thu, 06 Sep 2018 10:47:19 +0000
Message-ID: <45933.c419050021@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-419050021
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Hmm, I must have mistyped, your workaround does appear to work after all. Thanks for that, I will try using it.

@oxij it was my understanding that `stdenv.mkDerivation` produces a plain derivation, because it returns you the result of calling the builtin `derivation`. What distinguishes a plain derivation from one what has been built using a utility function like this? Is it that `passthru` is an attribute given to `mkDerivation`, but that it isn't stored on the underlying derivation object?
