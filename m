From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Tue, 23 Jun 2015 11:05:27 +0000
Message-ID: <1868.c114445739@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-114445739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading comments above (as I don't remember any of this), the easiest work around seems to provide _some_ `libnss_sss.*` impurely. Perhaps the one from your OS, as I can't see sssd in nixpkgs.

`LD_LIBRARY_PATH` is a way to do it. However, I wouldn't just directly add the directory of `libnss_sss.*` into it, as there will likely be many other libs that you probably don't want to override. Personally, I would just create some new directory, then symlink `libnss_sss.*` from it, and add it to `LD_LIBRARY_PATH`.
