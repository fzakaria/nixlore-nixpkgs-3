From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some overrideDerivation cleanups
Date: Thu, 14 Jun 2018 20:30:54 +0000
Message-ID: <41732.c397428517@nixpkgs.nixlore.dev>
In-Reply-To: <41732@nixpkgs.nixlore.dev>
References: <41732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41732#issuecomment-397428517
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed that, but I couldn't use `meta` as the attribute in the top level, because apparently `{ meta ? meta }: ...` tries to use the arguments `meta` for the default value, didn't know that (and it doesn't make any sense for it to be that way)!
