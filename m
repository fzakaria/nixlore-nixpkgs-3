From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 17:42:03 +0000
Message-ID: <24838.c293971442@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293971442
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin

I don't think gorm supports the .xib format. Apple just added it in Xcode 5 to support version control that didn't like changes to binary files. You're right that it's probably not too complicated and somebody with some RE skills like yourself or others could probably get it working but looking at xib2nib source, it's definitely not going to be too easy.

We actually have gorm in nixpkgs but it looks like it's broken right now on darwin at least.

I don't know if you've got any connections at Apple but maybe if we beg we can get them to open source ibtool? It definitely doesn't have a lot of applications for the average user but it certainly would make this whole thing easier. I suspect, however, that it would be impossible to open source ibtool without open sourcing the whole Cocoa framework and interface builder which is understandably closed source.

Also: do you know what's going on with Hydra? pinentry_mac isn't building for some reason but I can't get any logs on it. They're all in some non-text format. Maybe gzip?

https://lists.gnu.org/archive/html/gnustep-dev/2013-08/msg00078.html
http://wiki.gnustep.org/index.php/XIB
