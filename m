From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 22:54:51 +0000
Message-ID: <6883.c84467402@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84467402
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I'm not quite sure what you're planning to do. You said you'll update kdelibs in kde4. Are you planning to update it but leave kdeApps.kdelibs as is? Because that makes no sense to me. If we want to have the same kdelibs version for everything it's most sensible to update kde4.kdelibs and "drop" kdelibs from kdeApps expressions. After all we're already depending on kde4.kdelibs via things like kde4.akonadi and kde4.baloo, there is no reason to bring in another build of kdelibs, it will only cause problems.

I'm not familiar with override, but I think just dropping kdeApps.kdelibs solves the problem at its root rather than fixing up a broken design.
