From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Fri, 15 Apr 2016 06:21:06 +0000
Message-ID: <14664.c210302400@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-210302400
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux we should have `libiconv = glibc`. The thing is that `stdenv.isLinux` is currently a wrong condition if cross-compiling from linux to non-linux, though I'd hope to fix that around #10874. EDIT: of course, bootstrapping for some platforms may not count on this.
