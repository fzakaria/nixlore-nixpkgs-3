From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Cygwin hooks for stdenvNative and cygwin fixes for various packages
Date: Sat, 14 Feb 2015 10:23:38 +0000
Message-ID: <6101.c74369741@nixpkgs.nixlore.dev>
In-Reply-To: <6101@nixpkgs.nixlore.dev>
References: <6101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6101#issuecomment-74369741
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches: as suggested, on your place I'd consider creating a derivation that extracts all the cygwin patches, so it's easier to update (once upon a time); then they could be used like `optional stdenv.isCygwin "${cygwinPatches}/pkgconfig-foo.patch"`.
