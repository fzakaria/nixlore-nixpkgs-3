From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Sun, 18 Nov 2018 13:23:54 +0000
Message-ID: <48116.c439692565@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-439692565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I wouldn't do that by itself, as "desktop" users typically want these IMHO.  I'm still not sure in what way exactly these configs should best be "triggered".  ATM I suppose it might look like factoring out the common desktop code into one place (a profile or option) and have all display managers trigger that code by default.  I'd expect these would be `mkDefault` lines, so they should be easily overridden individually, even as a result of other options, as there can't be one configuration to suit everyone.
