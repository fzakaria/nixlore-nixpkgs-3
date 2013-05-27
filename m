From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vboot_reference: tools needed for installing custom OS on Chromebooks
Date: Mon, 27 May 2013 21:08:14 +0000
Message-ID: <565.c18514803@nixpkgs.nixlore.dev>
In-Reply-To: <565@nixpkgs.nixlore.dev>
References: <565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565#issuecomment-18514803
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting.  If I'm reading the build logs correctly, this is happening on i686-freebsd.  Am I right?

In that case, my system check at the top of the file is broken somehow, because on i686-freebsd this package is not supposed to build  (libuuid is part of util-linux, which is linux specific).

I admit to have copy pasted that check from bittorrentsync/default.nix...

Unfortunately I don't really have a freebsd at hand.  Can someone give me a hand in debugging and fixing this?  Can I somehow use nix command line on linux to evaluate the build input as if my system were i686-freebsd?
