From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sun, 10 Aug 2014 08:20:16 +0000
Message-ID: <247.c51709128@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-51709128
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For librsvg I'm not really convinced, but I think it's ok for now. Think that instead of having gdk-pixbuf + librsvg inputs, you may have gdk-pixbuf-loaders which propagates gdk-pixbuf and librsvg and has a build hook which sets the variable. I'd like to do this way but as said librsvg is fine too.

For IM modules as I understood it, you have a loaders list in a file, then you choose the IM with an env variable. Therefore a "meta package" with all the im modules in the loaders seems natural. The env variable is something the user can set in nixos or outside of nixos.
