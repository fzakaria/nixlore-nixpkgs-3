From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 21 Sep 2021 13:54:23 +0000
Message-ID: <55276.c924013217@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-924013217
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/138178 now uses `/run/nss-modules`, and lookup for that path is patched into glibc, in addition to LD_LIBRARY_PATH.

I don't think we should use `nix` to manage NSS modules on non-NixOS systems, but load the ones provided by the distro, as it's distro configuration.

This doesn't really change any behaviour on non-NixOS compared to before right now.

We could add `/usr/lib` into that patch as well (only for NSS module loading, to make nix-built binaries and NSS behave better on non-NixOS without nscd running), but that should be a followup.
