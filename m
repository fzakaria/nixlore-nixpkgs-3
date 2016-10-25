From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: take libusb include path from pkg-config
Date: Tue, 25 Oct 2016 18:26:00 +0000
Message-ID: <19734.c256126317@nixpkgs.nixlore.dev>
In-Reply-To: <19734@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734#issuecomment-256126317
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was no special reason why I have not removed those paths. I have
simply not thought about it. I will remove the paths and update the
PR. 

On Fri, Oct 21, 2016 at 01:36:40AM -0700, Peter Simons wrote:

> peti commented on this pull request.
> 
> > @@ -0,0 +1,11 @@
> > +--- a/configure
> > ++++ b/configure
> > +@@ -8872,7 +8872,7 @@
> > -    { $as_echo "$as_me:${as_lineno-$LINENO}: checking libusb include dir" >&5
> > - $as_echo_n "checking libusb include dir... " >&6; }
> > -    usb_incdir_found="no"
> >   +-   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0"; do
> >   ++   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0" "$($PKG_CONFIG --variable=includedir libusb-1.0)/libusb-1.0"; do
> 
> Why didn't you remove those impure paths from the list? Nix builds should never use those locations.
> 
> ## 
> 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/19734#pullrequestreview-5218001
