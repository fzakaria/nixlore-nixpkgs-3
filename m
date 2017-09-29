From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Fri, 29 Sep 2017 10:34:34 +0000
Message-ID: <28385.c333092631@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-333092631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*I missed the mention somehow, though I can't see how the issue is related to me.*

I can't say I understand the root of this.  It tries to install/copy file(s) into a directory that wasn't created (yet).  Perhaps some `mkdir -p "$out"/lib/QtCore.framework/Contents/MacOS/QtCoreError` before installation would fix it?  (I don't even have a Darwin machine.)
