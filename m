From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Wed, 06 Jul 2016 18:55:50 +0000
Message-ID: <16733.c230870061@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-230870061
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks `echo` only if you do crazy hacks like symlinking `-u` to `/bin/echo` to add -u to its command line. Then coreutils will see the name as `-u` and won't know what to do with it.

I don't think that is a serious concern on NixOS/nixpkgs.
