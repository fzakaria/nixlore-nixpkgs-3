From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 24 Sep 2017 09:47:39 +0000
Message-ID: <29290.c331699101@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331699101
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, except for the gdm case (which gets struck earlier), I think the real error line is
> .../bin/xauth: file /home/sophia/.Xauthority does not exist

You could try some proposals found on the internet ([like these](https://superuser.com/questions/806637/xauth-not-creating-xauthority-file)), but I would first try a different DM &ndash; I have personally good experience with lightdm.  GDM tends to be difficult to package well in NixOS and wasn't much used/maintained by NixOS people around 17.03 AFAIK; slim is the default but that's been [heavily disputed](https://github.com/NixOS/nixpkgs/issues/12516) as it's been unmaintained upstream for many years now.
