From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:51:27 +0000
Message-ID: <25289.c298035249@nixpkgs.nixlore.dev>
In-Reply-To: <25289@nixpkgs.nixlore.dev>
References: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289#issuecomment-298035249
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no strong feelings about this, but it does seem that the "emulate" behaviour is already secure enough. So it might be more appropriate to add this to the hardened profile.

If I read that LWN article correctly, this will break programs using a Glibc from before around 2011. (Not just statically linked programs BTW, any Nix closure containing an old Glibc will also break.)
