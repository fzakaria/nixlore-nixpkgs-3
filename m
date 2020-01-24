From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: auto patch wheels with manylinux RPATH
Date: Fri, 24 Jan 2020 21:45:24 +0000
Message-ID: <78441.c578314176@nixpkgs.nixlore.dev>
In-Reply-To: <78441@nixpkgs.nixlore.dev>
References: <78441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78441#issuecomment-578314176
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the future of manylinux will just depend on glibc for compatibility, https://www.python.org/dev/peps/pep-0600/. There may be standardization in nix around how you express required linked libraries. But I think altering the RPATH for everything is somewhat undesirable because the closure size becomes very large

I will defer to @FRidh for this
