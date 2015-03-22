From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 17:44:30 +0000
Message-ID: <6883.c84664926@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84664926
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt my system with your change. The result is that now all the KDE4 apps are having style problems. See picture: http://www.pasteall.org/pic/show.php?id=85653 . Here Konsole is a KF5 app and it has the white Breeze theme, but KDevelop is grey. The KDE5 application style settings have no effect on KDE4 apps now - previously, the ones that got linked to kde4.kdelibs were integrating well.

I think the reason for the change is the default profile path. The kdeApps.kdelibs used ~/.kde5, while the old kde4.kdelibs used ~/.kde . You can see a proof of this in my screenshot, where KDevelop files are put into ~/.kde5, and KDevelop has "forgotten" about my previous configuration due to this change.
