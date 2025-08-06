From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 07:50:31 +0000
Message-ID: <61575.c3157892605@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3157892605
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should just get rid of pkgsStatic alltogether* and allow building both statically and dynamically linked in regular pkgs.

Isn't this is a huge waste of space? You would immediately double the size of a system, unless perhaps you store the static libraries in a different output.

> 1. We treat it as cross-compiling, but many compilers don't. They can't make a distinction between a host and a target that have the same arch, os and libc, and only differ in whether they compile static or not.

Well, they're broken and we should fix them.  The plan has always been turning cross-compilation by default, so actual cross-compilation will improve dramatically. See https://github.com/NixOS/nixpkgs/pull/87909
