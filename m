From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Fri, 20 Dec 2019 00:18:22 +0000
Message-ID: <75798.c567733980@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-567733980
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in nixpkgs exactly that information is available through that option, and with that any reason to put both into a build is gone.

@tobim I have tried your approach in the past (for [static-haskell-nix](https://github.com/nh2/static-haskell-nix)) and and found it forbiddingly much effort:

* Some use cases need both static and dynamic libs. Static cally linking Haskell projects that also require TemplateHaskell (#61575) is an example.
* `pkg-config` support does not always work correctly with split outputs, making it much harder to build things.
* Both `autoconf` and `meson` organise their build options such that you can turn on/off static/shared dependently of each other, thus mapping naturally to `enableShared`/`enableStatic`.
