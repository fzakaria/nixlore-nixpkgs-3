From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Sat, 12 Jan 2019 09:05:07 +0000
Message-ID: <30926.c453732077@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-453732077
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Debian they have "packages" and "source packages". For example `libgtk3.0-cil` is a "package" that is based off a source package called `gtk-sharp3`. In Nixpkgs, we do not have this difference, we have packages and derivations. But we name them the same thing (even `src` is itself a derivation of some sort). So when a Debian package wants `libgtk3.0-cil`, you look this up and find that Debian says it is based on a source package called `gtk-sharp3`. Then you can search Nixpkgs for something that looks like `gtk-sharp3`.

For example:

A "source package" called `webkit-sharp` https://packages.debian.org/source/jessie/webkit-sharp produces 3 binary packages:

* `libwebkit-cil-dev`
* `libwebkit1.1-cil`
* `monodoc-webkit-manual`

The actual upstream for the source package is at: https://github.com/mono/webkit-sharp
