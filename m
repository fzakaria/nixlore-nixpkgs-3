From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdf5 pulls in gcc-wrapper
Date: Tue, 21 Aug 2018 15:27:54 +0000
Message-ID: <29889.c414715820@nixpkgs.nixlore.dev>
In-Reply-To: <29889@nixpkgs.nixlore.dev>
References: <29889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29889#issuecomment-414715820
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fun problem found via `doCheckByDefault`. With 82667fee37e306deb20cf7abdfe9ed0b896a7183 applied `h5cc` fails with

```
h5cc: line 318: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-wrapper-7.3.0/bin/gcc: No such file or directory
```

in installcheck phase, and this `eeeeeeeeeeeeeeeee*` is made by `remove-references-to`.

I guess nobody uses binaries this package has in nixpkgs, but having those be broken by default isn't nice, I think.

I can't reopen this, but I suggest doing so and solving this by splitting the package into multiple outputs or something.
