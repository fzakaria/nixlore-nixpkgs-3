From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 26 Nov 2019 11:56:08 +0000
Message-ID: <71328.c558596266@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#issuecomment-558596266
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased on master and addressed PR comments. Big thanks to @flokli and @andir for the review :pray: :slightly_smiling_face:.

I made the following changes:

- create one systemd unit per network namespace
- escaped network namespace name when passing it into the unit definition
- ported test to python and expanded it to test creation of multiple namespaces

@flokli I had not noticed that my previous approach could result in the deletion of already created network namespaces, thanks a lot for pointing this out. I believe that the one systemd unit per netns approach suggested by @andir should fix this, do you agree?

Regarding https://github.com/systemd/systemd/pull/11710, I would be very happy to use it if and when it lands, but I wanted something simple and declarative that I could use in my config today. I would also note that since https://github.com/NixOS/nixpkgs/commit/412f6a967d0d545686e284bfb3fdfe6015eb8bb1 we have modules in master that take network namespace names as arguments, so I think having a nixos native way to create them is beneficial today.
