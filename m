From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 18:59:38 +0000
Message-ID: <6883.c84423061@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84423061
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I do not understand your preference. From my perspective, this is the easiest solution to "correctly" support KDE4 code in kdeApps. As you can see my pull request removes more code than it adds :)
- Since as you have mentioned, KDE4 code will be phased out of kdeApps, there shouldn't be much KDE4 related maintenance other than updating the kde4.kdelibs version when a new version is released, and removing all kde4 dependencies in kdeApps as KDE4 is phased out.
- Manual changes to the auto-generated KDE4 manifest are fine because there presumably won't be another full KDE4 release - they aren't a maintenance burden.
- KDE4 apps in kdeApps get to rely on the stable kde4 expressions for their dependencies, instead of having to rewrite them.
- I don't think we should worry about breaking any KDE4 apps with the kdelibs updates, after all kdelibs updates should be fully backward compatible.
