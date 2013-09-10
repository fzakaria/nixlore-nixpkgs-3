From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress does not run
Date: Tue, 10 Sep 2013 11:29:29 +0000
Message-ID: <710.c24152758@nixpkgs.nixlore.dev>
In-Reply-To: <710@nixpkgs.nixlore.dev>
References: <710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/710#issuecomment-24152758
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: Somehow Dwarf Fortress fails to load png files on NixOS. This only started recently, a build of Dwarf Fortress from a few months ago was working fine.

I tried different package combinations of packages, but couldn't get it to work.

The current 'hack' in the branch I mentioned symlinks the broken .png files to .bmp. This _could_ have some performance implications, but they shouldn't be a problem as the bitmaps are only used for text.

It might be necessary to remove the ~/.config/df_linux directory after upgrading (make sure to backup your saves!).
