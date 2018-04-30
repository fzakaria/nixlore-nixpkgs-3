From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Mon, 30 Apr 2018 19:24:07 +0000
Message-ID: <39683.c385502219@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385502219
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 It looks like we are getting infinite recursion with krb5 (curl depends on it, so anything using fetchurl needs it). I wonder if this is a case where we really need "libOnly"?

There are a few similar "bootstrapping" derivations that are needed for similar reasons like:

- fetchurlBoot
- libkrb5
- utillinuxMinimal
- maybe more?

It would be nice to hide these so people don't accidentally use them directly. Not sure if that is possible though.
