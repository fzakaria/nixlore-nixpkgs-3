From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS doesnt run from NIX on Ubuntu
Date: Fri, 27 Jan 2017 09:34:54 +0000
Message-ID: <22176.c275624383@nixpkgs.nixlore.dev>
In-Reply-To: <22176@nixpkgs.nixlore.dev>
References: <22176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22176#issuecomment-275624383
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qgis explicitly asks for the users' site-packages, I guess because it is a feature to install modules as a user. This is something that can always break because we can never guarantee that the users' Python is compatible with ours nor that the users' Python actually works :)

The reason it eventually breaks is because it seems Ubuntu doesn't provide `_sysconfigdata_nd` where Python looks for it. Note that we actually also don't provide `_sysconfigdata_nd` (and I have no idea why not).

Furthermore, I saw we still use `prefix PYTHONPATH` in this expression...
