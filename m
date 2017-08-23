From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Wed, 23 Aug 2017 18:54:41 +0000
Message-ID: <28464.c324429846@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324429846
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Host's kernel isn't accounted in derivation hashes, so acting based on that would be an impurity, and you might get surprises when using substitutes, copying to other hosts, changing kernels, etc.  I would most likely prefer some *explicit* option when desiring this workaround, perhaps `packageOverrides` or something like that.
