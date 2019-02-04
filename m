From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Mon, 04 Feb 2019 17:40:24 +0000
Message-ID: <50316.c460341021@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-460341021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Had a discussion at FOSDEM about how we (ab)use nscd to pass nss modules, as described in https://github.com/NixOS/nixpkgs/pull/50316/commits/1d5f4cbb784904e0a6420cc62b0b24ca0873abc5.

This seems to be a bad idea, due to glibc falling back to local resolving (with broken nss modules) after very quick timeouts.

Can we get glibc to load nss modules from some global `/run/nss-modules` path instead, pointing to something in the nix-store?
