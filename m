From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 19:39:34 +0000
Message-ID: <8324.c111869707@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-111869707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now, though I don't see why anyone should attempt listing during canonicalization. This problem shouldn't happen in chrooted builds (which are preferred), but I guess we can fix this case in that way.
