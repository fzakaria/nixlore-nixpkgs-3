From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 12:13:03 +0000
Message-ID: <2856.c45408537@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45408537
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan The only thing I wonder about is why you need to add the rpaths.  Each library should be encoding its "install_name" within the library image, whose directory then automatically becomes an rpath added to the executable at link time.  If this is not true, then that expression needs to be fixed.  I recently had to do this for graphite2, for example.
