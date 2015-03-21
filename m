From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 22:32:10 +0000
Message-ID: <6883.c84462984@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84462984
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<blockquote>
I foresee a problem with making kde4 rely on kdeApps.kdelibs, if we have multiple versions of kdeApps (latest, stable). When one uses the newer version but kde4 is using the older version, this problem will recur.
</blockquote>

This is already a problem for everything that uses Qt. In the KDE Frameworks packages, I solve it by using `override` wherever I call a Qt package from outside the collection. I can do the same here by overriding `kde4` wherever needed.
