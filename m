From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: reduce closure size
Date: Sat, 27 Feb 2016 20:57:58 +0000
Message-ID: <13514.c189724496@nixpkgs.nixlore.dev>
In-Reply-To: <13514@nixpkgs.nixlore.dev>
References: <13514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13514#issuecomment-189724496
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the `postFixup` phase intended to fix broken RPATH links among the libraries. Indeed, some deeper-nested *.so files seem to be broken with this PR, according to `ldd`.
