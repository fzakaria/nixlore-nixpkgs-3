From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ikiwiki test suite is broken
Date: Wed, 02 Sep 2015 09:29:14 +0000
Message-ID: <9473.c136997135@nixpkgs.nixlore.dev>
In-Reply-To: <9473@nixpkgs.nixlore.dev>
References: <9473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9473#issuecomment-136997135
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**outdated comment, don't read, to be deleted**

Yes the fact is that ghostscript is no more a runtime dep for imagemagick. @edolstra reverted the commits but forgot the necessary configureFlags for ghostscript and rsvg, see https://github.com/NixOS/nixpkgs/blob/5d2fd00457c19fc92f5c9ebd9b61aa3702351b32/pkgs/applications/graphics/ImageMagick/default.nix#L47 .

For ikiwiki it can be fixed by adding ghostscript in the buildInputs, but the question is whether we want imagemagick to keep reading pdf by default or not.

EDIT: was looking the wrong file. The problem is that `ghostscript = null` by default. So I guess that's wanted. The fix for ikiwiki should be to either add ghostscript to the buildInputs then, but in the service also add ghostscript, or rebuild a new imagemagick.

EDIT 2: imagemagickBig is still not able to read pdf, it has no runtime dep on ghostscript at all.
