From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.27.1 -> 2.28
Date: Fri, 13 May 2016 19:48:35 +0000
Message-ID: <15048.c219142224@nixpkgs.nixlore.dev>
In-Reply-To: <15048@nixpkgs.nixlore.dev>
References: <15048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-219142224
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, util-linux isn't in (build-time) closure of nix. The problem would arise if we now bumped `lib/minver.nix`, causing refusal of evaluating anything by older nix versions.

> Is it possible to specify both sha256 and sha512 hashes?

That won't help much. Changing hash type has to cause a rebuild, at least unless we make principal changes in nix itself.
