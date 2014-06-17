From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to do compile-install only for _some_ packages?
Date: Tue, 17 Jun 2014 19:27:55 +0000
Message-ID: <2846.c46353629@nixpkgs.nixlore.dev>
In-Reply-To: <2846@nixpkgs.nixlore.dev>
References: <2846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2846#issuecomment-46353629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix gets binaries from the channel, if available for exactly same thing you're attempting to build. Otherwise it builds from source (all applied on package-level granularity).

You can prefetch tarballs into nix store by `nix-prefetch-url file://...`. If they're the same hash nix needs, it will pick them up automatically.

(Reopen if needed.)
