From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Mon, 05 Oct 2015 16:27:10 +0000
Message-ID: <9680.c145590999@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-145590999
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduarrrd : I managed to package digikam so that it work in any DE. I used some of the strategies
@ttuegel used in his branch for the KDE 5 packages (immutable sycoca + wrapper). You can see
the details in #10219. I am certain same techniques can be used to fix both okular and genview (I had
the same oxygen issue with digikam). For `gwenview` to use the kipiplugins, we will however have to
create a separate kipiplugins package built from digikam sources (this is what is done on debian / ubuntu).
