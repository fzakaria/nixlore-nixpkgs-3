From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Sun, 07 Jun 2015 23:36:11 +0000
Message-ID: <7370.c109814076@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-109814076
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is almost ready to be used. It depends on #8204 and #8013 (which also depends on #8204).

I now have two VM tests, built on top of the 169.254.169.254 user-data simulation functionality I put together in #8013. One tests that we still work properly with the NixOps user-data format, and the other ensures that we process the new-style configuration properly.

The main remaining thing I'd like to do is not force the user-data to contain a channel marker. To do that, I need to pre-populate the channel from the "host" building the image, so that it matches the actual content of the image. I expect not specifying a channel to be the common case, because it means minimal downloads to rebuild the system. Not having this means that one of the two tests is fairly slow, since it has to download a ton of NixOS stuff from the internet to reconfigure itself.

There's still a lot of stuff I'd clean up but we're getting close. Looking forward to feedback from anyone interested.
