From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Fri, 06 Sep 2019 21:04:43 +0000
Message-ID: <68035.c529013942@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-529013942
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About writing the setup hook in python: I have the secret hope that if this setup hook proves useful, it may become part of stdenv, like patchShebangs. If this is the case, writing it in bash is a plus.
I would have gone the python way if there was a compelling feature, like a python module to escape/unescape Exec= lines. There is none (pyxdg is just useless), so I would prefer bash. (I also considered perl, but https://metacpan.org/pod/File::DesktopEntry can only read but not write argv arrays as Exec= value).
