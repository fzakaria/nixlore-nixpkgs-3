From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 12:44:51 +0000
Message-ID: <81278.c592497291@nixpkgs.nixlore.dev>
In-Reply-To: <81278@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#issuecomment-592497291
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I was under the impression that `pythonPackages.tensorflow` was already broken.

When I try to build it on `master`, I get the following message:

```console
$ nix-build -A python37Packages.tensorflow
error: Package ‘openssl-1.0.2u’ in /home/illabout/git/nixpkgs/pkgs/development/libraries/openssl/default.nix:130 is marked as insecure, refusing to evaluate.

Known issues:
 - Support for OpenSSL 1.0.2 ended with 2019.

You can install it anyway by whitelisting this package, using the
following methods:
...
```

I don't think this should hold back updating `tensorflow-bin`.

Although, it would also be great to get an up-to-date version of `pythonPackages.tensorflow`.  It is unfortunately out-of-scope for this PR though.
