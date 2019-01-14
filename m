From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 18:13:58 +0000
Message-ID: <53946.c454105249@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454105249
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer a shim that complains, like what gentoo uses:

https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-apps/attr/files/xattr-shim.h?id=077738eb8a9905827e615ddb1ac2e788337b1291

I don't know much about the change but either it's wrong and should be reverted or it's "right" and non-compliant programs should have their usage flagged or rejected, depending on the reasons for the change.  Yes there are grays between but that's why I suggest the gentler shim/warning approach :).

This also avoids propagating the libc dep, although I'm not sure that is ever useful here O:).
