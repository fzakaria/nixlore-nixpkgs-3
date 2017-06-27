From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split off perl-dependent components of groff?
Date: Tue, 27 Jun 2017 06:48:02 +0000
Message-ID: <26892.c311268589@nixpkgs.nixlore.dev>
In-Reply-To: <26892@nixpkgs.nixlore.dev>
References: <26892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26892#issuecomment-311268589
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd add another output for the perl stuff and use `moveToOutput` on them.  Still, it's necessary to check if that breaks some internal groff "links".

Reverse dependencies will also need some work, unless e.g. groff defaults to the perl output which also gets symlinks to the non-perl binaries.
