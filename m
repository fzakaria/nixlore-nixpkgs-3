From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Wed, 05 Jul 2017 06:53:04 +0000
Message-ID: <24683.c313017310@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-313017310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I haven't realized &ndash; these don't work like regular tarballs and that might be why `tarballs.nixos.org` doesn't work ATM.  (I don't remember if we did try to mirror all texlive in there or not.)

The problem is that the output of the fetch isn't the tarball itself, but it's an unpacked tree with additional fixes, therefore the hash of the tarball and hash of the output differ. (This is to avoid having the data in nix store multiple times, as full texlive takes gigabytes.)  It's possible the upload script used the tarball hash instead of the output hash...
