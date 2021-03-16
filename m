From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Tue, 16 Mar 2021 20:22:41 +0000
Message-ID: <60260.c800577351@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-800577351
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  How would you get rid of the GDK_PIXBUF_MODULE_FILE environment variable?

@timor most likely by injecting it to: https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/queryloaders.c#L307 and https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L376 or by playing with `GDK_PIXBUF_LIBDIR`
