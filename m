From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 26 Dec 2015 23:39:54 +0000
Message-ID: <11798.c167371622@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167371622
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm sure. I haven't come across `allowed-references`, though, so perhaps we're still not on the same page.

EDIT: I realize I asked for input from more people somewhat further along this road than is ideal. The first attempt at fixing this that worked for me was simply replacing the naked call to `readlink` in `ld-wrapper.sh` with a call to `@coreutils@/bin/readlink`.

The more ambitious explicit setting of all PATH variables has caused this reference from `stdenv` to `bootstrap-tools`. I can walk back the PATH idea, but I'd like us all to put our heads together to see if we can make it work as this issue slipping through for so long was a bit concerning.
