From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql.withPackages: Fix meta
Date: Fri, 25 Dec 2026 14:51:44 +0000
Message-ID: <606511.c8069167761@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#issuecomment-8069167761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at this in detail and made a few fixes myself:
- Fixed the orioledb package missing a homepage.
- Fixed `postgresql_jit` showing "with the following extensions: postgresql-18.x" - it shows "JIT" now.
- Fixed maintainers / teams inheritance.
- Gave the list of licenses a pass through `lib.unique` - the big majority of PostgreSQL extensions is licensed under the same license, so this would just be repeated a lot of times in the usual case.

It now does what I would expect it to do in the cases I tested.
