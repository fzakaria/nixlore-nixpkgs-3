From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf 2.31.7 does not build on Darwin
Date: Wed, 30 Sep 2015 07:40:59 +0000
Message-ID: <10136.c144314905@nixpkgs.nixlore.dev>
In-Reply-To: <10136@nixpkgs.nixlore.dev>
References: <10136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10136#issuecomment-144314905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that 2.31.6 works and 2.31.7 doesn't?  Could it be due to some source of non-determinism instead?

Hmm, I see that the error is in the `tests` directory, so ATM I think it will be best to just avoid tests on Darwin. I'm not sure if plainly `doCheck = false;` will be enough not to compile the tests.
