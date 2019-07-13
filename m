From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Sat, 13 Jul 2019 11:24:48 +0000
Message-ID: <56033.c511114381@nixpkgs.nixlore.dev>
In-Reply-To: <56033@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#issuecomment-511114381
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I found out this is because Nix hacks are disabled for some packages. Instead of this I propose:

1. Drop one part of Nix hacks (disabling timestamp checking) because somehow it just works without it for Tensorflow now, and I assume for other packages too;
2. Always use Nix hacks for building Nix packages because that's much easier w.r.t. various environment variables that Nix uses.
