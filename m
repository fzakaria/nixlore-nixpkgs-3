From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Wed, 22 Nov 2017 00:54:02 +0000
Message-ID: <31889.c346209169@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-346209169
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange.  The log claims that server running is 1.19 and you attempt to load vboxvideo for 1.18, i.e. that's exactly the thing that the line is trying to fix by installing 1.18 server instead if you specify `"vboxvideo"` in `videoDrivers` (the line you're about to delete).
