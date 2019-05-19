From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: allows building for aarch64
Date: Sun, 19 May 2019 21:52:44 +0000
Message-ID: <61726.c493794954@nixpkgs.nixlore.dev>
In-Reply-To: <61726@nixpkgs.nixlore.dev>
References: <61726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61726#issuecomment-493794954
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely confident on the patch for `Make.conf`, but it seemed the less convoluted way to make their build system use the right tools. Otherwise the makefile **strongly** assumes cross-compilation with the specified toolchain.

The actual `prefix` variable was already neutered via make flags, it could be kept or removed from the patch. It doesn't really matter.

cc @matthewbauer
