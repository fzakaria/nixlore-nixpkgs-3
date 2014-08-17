From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adom-1.20 (rogue-like game)
Date: Sun, 17 Aug 2014 10:50:45 +0000
Message-ID: <3301.c52418839@nixpkgs.nixlore.dev>
In-Reply-To: <3301@nixpkgs.nixlore.dev>
References: <3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3301#issuecomment-52418839
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a standard build, no network access is allowed. (It is only enforced in chrooted builds, though.) Why don't you use fetchurl to fetch the source?

It is possible to do directly what you're trying via a fixed-output derivation (which is how fetch\* are implemented), but to me it seems better to use the standard ways.

BTW, the resulting binary script has no shebang, so e.g. my shell refused to run it.
