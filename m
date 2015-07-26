From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size increase
Date: Sun, 26 Jul 2015 07:46:15 +0000
Message-ID: <8990.c124953781@nixpkgs.nixlore.dev>
In-Reply-To: <8990@nixpkgs.nixlore.dev>
References: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-124953781
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Pushed a libdmtx fix.
- Libtool: it's because I made it a propagated build input in 0ffb98828. I don't see any documentation why (and don't remember clearly), so we can try no longer propagating it and fixup builds that do need `m4` with `libtool`. It's ~0.5 MB, pulls in nothing else, and I consider `libtool` a build tool that shouldn't be in system closures anyway, but we can try it.
- Heimdal: attribute `heimdalFull` pulls `flex` but `libHeimdal` doesn't. /cc maintainer @wkennington.
