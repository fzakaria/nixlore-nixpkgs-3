From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 06:34:07 +0000
Message-ID: <15095.c216116406@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216116406
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm not sure where to draw the line on combinator rediculousness. One thing to consider is when the inputs of one package set are drawn from the ouputs of the the containing package set, one can always just use `extend` on the outer package set instead of override on the inner. In that case, plain `mkObject` with a `callPackage` that doesn't attach any `override` field might work best.
