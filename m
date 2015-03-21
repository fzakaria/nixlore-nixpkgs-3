From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 23:37:50 +0000
Message-ID: <6883.c84474023@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84474023
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I would just be careful to have the same exact derivation, so that we don't have a (default) kde4.kdelibs and kdeApps.kdelibs which are the same version but different. Passing the URL achieves this automatically, but I agree it's not as flexible as passing a derivation.

If we are to pass a derivation, then would it make sense to kill the kde4.kdelibs derivation, and make kde4 by default just use kdeApps_stable.kdelibs?
