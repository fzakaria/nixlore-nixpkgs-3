From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Wed, 03 Jul 2019 18:21:13 +0000
Message-ID: <23175.c508203935@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#issuecomment-508203935
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the most elegant solution would be a universal lsb_release script, that works on any linux distribution by trying out different release files. Then our package works also on other distros. But they probably have their own package.

Would be easy to implement if they would have the same format, but this is probably not the case and the other files are probably not standardised (but I haven't checked that). It might therefore be better to focus on `/etc/os-release` for now, but from a non-technical side it would be nice to support other files as well.

> So the priority should be to fix the problems on NixOS by providing a working lsb_release.

I've opened #64258 and will close this PR for now.
