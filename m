From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLinux: add overrides for modules
Date: Mon, 19 Feb 2018 11:35:20 +0000
Message-ID: <34672.c366663791@nixpkgs.nixlore.dev>
In-Reply-To: <34672@nixpkgs.nixlore.dev>
References: <34672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34672#issuecomment-366663791
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the gain of
`  buildLinux = makeOverridable (import ../os-specific/linux/kernel/generic.nix { inherit perl bison ... });`
vs
`  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/generic.nix { });`
I tried to rebase but it adds other dependencies so I would like to understand why I should convert it to an import (or if you want to do it, please feel free).
