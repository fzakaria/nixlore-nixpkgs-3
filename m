From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: temporary sourceforge sources are being used
Date: Thu, 14 Jul 2016 13:50:07 +0000
Message-ID: <16900.c232670881@nixpkgs.nixlore.dev>
In-Reply-To: <16900@nixpkgs.nixlore.dev>
References: <16900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16900#issuecomment-232670881
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanimahesh The problem is that _downloads.sourceforge.net_ is actually the official way to download tarballs from SourceForge. What makes it so unreliable is the same ticketing and load-balancing system SourceForge wants us to use...

That's to say, before modifying travis, the list in _pkgs/build-support/fetchurl/mirrors.nix_ should be edited to start with the official _downloads.sourceforge.net_ to give SF a chance to regulate itself, and only fallback on the known servers list if the download fails or hangs.
