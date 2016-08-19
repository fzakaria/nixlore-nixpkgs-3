From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nano-2.6.3 fails to build on OS X ("undeclared identifier 'TIOCLINUX'")
Date: Fri, 19 Aug 2016 05:11:08 +0000
Message-ID: <17835.c240929465@nixpkgs.nixlore.dev>
In-Reply-To: <17835@nixpkgs.nixlore.dev>
References: <17835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17835#issuecomment-240929465
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's a problem with `nano-2.6.3` having some Linux-specific code added unconditionally. MacPorts has a version with that code just commented out: https://trac.macports.org/browser/trunk/dports/editors/nano/files/patch-src-winio.c.diff
