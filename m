From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Tue, 05 Jul 2016 22:47:16 +0000
Message-ID: <16733.c230625056@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-230625056
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the whole reason for the shebang stuff is to assist people that want to symlink to e.g. `/bin/echo`, but that doesn't exist on nixos in the first place.

Maybe we should just use the symlink version of the single binary and deal with breakage (if any) on a case-by-case basis.
