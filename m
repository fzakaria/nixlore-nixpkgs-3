From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Wed, 30 Dec 2015 08:48:27 +0000
Message-ID: <10816.c167958970@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-167958970
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stdenvNative` changes (in pkgs/stdenv/native/default.nix) seem useless now that `stdenvFreeBSD` is used instead. It's used by cygwin, for example, and it isn't clear to me if it would be broken by those changes (the alias targets might not be provided).
