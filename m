From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Thu, 24 Sep 2015 21:03:04 +0000
Message-ID: <10036.c143050366@nixpkgs.nixlore.dev>
In-Reply-To: <10036@nixpkgs.nixlore.dev>
References: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036#issuecomment-143050366
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that nix was trying to download was dhcpcd. But there were other packages. Anyway, I don't understand why dhcpcd was needed since the system was sending DHCP requests before that.

BTW, why does --keep-going fail in the end if something fails to build?  I'd rather make it switch no matter what.

Note that I haven't tested the fix in 5d8dae8.
