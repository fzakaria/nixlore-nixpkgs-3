From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Tue, 02 Feb 2016 09:31:30 +0000
Message-ID: <12757.c178474283@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-178474283
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick look, it seems that gnome shell uses GDesktopAppInfo for listing apps. To do this, of course GDesktopAppInfo doesn't scan all the .desktop files everytime, rather it watches xdg directories for changes using GFileMonitor: https://github.com/GNOME/glib/blob/master/gio/gdesktopappinfo.c

I think this kind of approach is used by many desktops in general, not only GNOME, I wonder how it has been solved for e.g. kde or xfce. @ttuegel @vcunat do you know anything about this problem already?
