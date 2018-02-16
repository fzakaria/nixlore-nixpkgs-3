From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 14:42:09 +0000
Message-ID: <35032.c366253562@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366253562
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it's bad UX: the behavior of `enableSeparateDataOutput` isn't documented and it's very easy to get the derivation in an inconsistent state, which takes a bit to debug. The only data I had when debugging this was `mkdir -p: missing operand`.

> If you have you no $data output, then you cannot enable enableSeparateDataOutput.
This, especially, needs to either be made clear to the user (potentially in the documentation but especially in the error) or to be made impossible to not fulfill.

Here are some suggestions:

1. Throw an error early if `enableSeparateDataOutput` is `true` but `$data` doesn't exist, with a message mentioning what's expected
1. Insert `$data` in the outputs if `enableSeparateDataOutput` is set, regardless of whether `outputs` was customized or not
1. Infer `enableSeparateDataOutput` from the `outputs`.

@peti I'll be happy to submit a PR if you think one of these makes sense, or if you have other suggestions.
