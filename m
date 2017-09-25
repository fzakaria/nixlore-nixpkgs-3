From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add pgadmin4
Date: Mon, 25 Sep 2017 12:43:11 +0000
Message-ID: <29770.c331868978@nixpkgs.nixlore.dev>
In-Reply-To: <29770@nixpkgs.nixlore.dev>
References: <29770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29770#issuecomment-331868978
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build it, and the QT part worked very well, I just run `nix-shell -p qt5.full` and it worked. The python part is kind of problem for me, I have used pypi2nix, but it couldn't build `unittest2` because of the problem in the `unittest2` itself. 
@periklis I don't understand the problem with the standalone application. Does it have to be a self-contained Qt app? What if we link to qt libs? I looked at amarok for example, and it's linked to kdelibs4 if I'm not mistaken.

**BTW**
If there're any problems running QT backend (which packages python interpreter, so we might have a problem with paths/libs, also it is not that useful at all, since it's just a kind of web browser) there's an option to run the app in a server mode.
In fact I just did that using virtualenv!
