From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: refactor & add optional dependencies
Date: Wed, 25 Feb 2015 11:06:52 +0000
Message-ID: <6422.c75942605@nixpkgs.nixlore.dev>
In-Reply-To: <6422@nixpkgs.nixlore.dev>
References: <6422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6422#issuecomment-75942605
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I wasn't sure if updated it was by hand completely or not.

I was originally looking in to rewriting the scripts since xorg changed their mirror's directory layout, (everything now being in /individual/<category>/) breaking the functionality of the tarball script.  I am looking at combining the tarball and expression generation into a single script and add a way to easily white list or black list packages (and versions) so that it doesn't unintentionally add unneeded/old/random packages like compiz that still exist on the xorg mirrors.  I also want to have it store things such as the hash of the file, filename, version, etc... in a json file (or something similar)  so that updating the expression doesn't require re-downloading tarballs that are up-to-date.  The intent is to hopefully make updating xorg much simpler and prevent out of date packages since I was finding some random packages here and there that haven't been updated in a while, and unfortunately due to the amount of packages in xorg it is a lot of work to keep track of.  When I do get around to this I'll let you know to get feedback or help.

If you have any thoughts or ideas let me know.
