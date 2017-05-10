From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Wed, 10 May 2017 12:27:45 +0000
Message-ID: <25023.c300466469@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-300466469
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't Xft.dpi already set according to fonts.fontconfig.dpi?

It seems it is set there, @lheckemann , but the effect is different from setting it in `.Xresources`.

> For me, setting fonts.fontconfig.dpi fixed most scaling issues in GTK applications.

For me, `fonts.fontconfig.dpi` doesn't solve it. Without setting it in `.Xresources`, both *Firefox* and *Gnumeric* do not scale as expected.

> I've had checked on a few machines, and in all cases the size/DPI values were correctly auto-detected by X.

I don't think X has any problem to detect/report dpi. The problem seems restricted to applications using recent versions of **gtk3**.

I guess the problem is GTK3 applications ignoring dpi settings in favor of the value `96`, unless it is set in `.Xresources`, @vcunat .

Can you confirm that both *Firefox* and *Gnumeric* scale correctly even without `Xft.dpi` set in `.Xresources`? Even after a logout/reboot?
