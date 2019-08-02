From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-theme depends on gnome-shell
Date: Fri, 02 Aug 2019 10:39:04 +0000
Message-ID: <65779.c517653869@nixpkgs.nixlore.dev>
In-Reply-To: <65779@nixpkgs.nixlore.dev>
References: <65779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65779#issuecomment-517653869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the impact is only the build time closure because it's native.

Since it only needs these types of packages for version string detection
we should be able to pass the values with the flags it provides.
```
--with-gnome-shell=<version>   build the gnome-shell theme for a specific version
--with-gtk3=<version>          build the GTK3 theme for a specific version

Note: Normally the correct version is detected automatically
and these options should not be needed.
```
That should be easy because we can access `gtk3.version`, etc. attributes.
However we'd need to check how the value is expected to be formatted.
