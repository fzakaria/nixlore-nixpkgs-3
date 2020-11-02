From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feat] composable buildGoModules deps
Date: Mon, 02 Nov 2020 14:37:30 +0000
Message-ID: <86465.c720510662@nixpkgs.nixlore.dev>
In-Reply-To: <86465@nixpkgs.nixlore.dev>
References: <86465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86465#issuecomment-720510662
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to circumvent the `depsSha256` &mdash; coming from a go perspective it feels very redundand (bad) deep down in the guts.

It feels disregarding the principle of standing on the shoulders of giants, which is very prominent in the go community. Ultimately, it reflects a value clash between nix way and go way.

In order to resolve this conflict, and have nix more acceptable for go people ("empowerment"), here is what we can do:

&rarr; pre-fetch `go.sum` & `go.mod` and put it alongside `default.nix`

Everyone would _intuitively_ understand what it's for and nix go packaging boilerplate would try to step out of the way as much as possible and would honour the go-ish way of doing things. The reproducability guarantees of nix would instantly support the idea for copying over a certain snapshot of those files, if we can conceive that we don't trust the origin repo (github) or the transport layer (https), which _is_ intuitively conceivable.

If we reinvent things, without a prominent and lengthy rock solid explanation, it implicitly says "we have to reinvent because how it is now, it's plain bad you st\*p\*d id\*\*ts".

I think that is not a subliminal message anyone want's to send out to the go community.
