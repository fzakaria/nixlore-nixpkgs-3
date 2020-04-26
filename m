From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sun, 26 Apr 2020 12:03:45 +0000
Message-ID: <85951.c619538735@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-619538735
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-619412670, I spent some time with @LnL7 and @lovesegfault yesterday to debug this. 

The failing command here is https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L813, which handles the case when `src` is a directory. It's not specific to rhash, but to all packages where `src` is provided as a directory.

Apparently, with this `binutils` bump, `cp -pr` suddenly forgets how to copy over files inside directories that don't have the `w` chmod set.

I don't really understand why it's the `binutils` bump  that's breaking this, and not `coreutils`…
