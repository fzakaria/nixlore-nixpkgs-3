From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPack.STGZ_Header.sh.in should reference /bin/sh
Date: Wed, 05 Feb 2020 21:13:27 +0000
Message-ID: <79268.c582615308@nixpkgs.nixlore.dev>
In-Reply-To: <79268@nixpkgs.nixlore.dev>
References: <79268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79268#issuecomment-582615308
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simpler workaround could be to remove executable bit from the share/cmake-3.16/Modules/Internal/CPack/CPack.STGZ_Header.sh.in so that `patchShebangsAuto` don't process that file.
https://github.com/NixOS/nixpkgs/blob/437e1f69be786bfbd06a611530bbd2fac6af1d35/pkgs/build-support/setup-hooks/patch-shebangs.sh#L102
