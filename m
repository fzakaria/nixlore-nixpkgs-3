From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions
Date: Mon, 13 Jul 2015 18:20:13 +0000
Message-ID: <8793.c121012418@nixpkgs.nixlore.dev>
In-Reply-To: <8793@nixpkgs.nixlore.dev>
References: <8793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8793#issuecomment-121012418
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem of this approach is that you have no idea which version of the extension you got and unless there is a Firefox update, you will get no update of the extensions.  Basically, you should be doing no network access at all, except under fetchURL.

Thus the extensions would have to be listed with their checksum, in order to verify that you are not downloading a compromised version.  As you don't want a modified version, you probably don't want to have a URL which is possibly changing over time.  Do addon.m.o have a static address for addons?  Can we get a listing with all addons versions?

Some addons are also shipped with some binaries, it would be nice if we could wrap these binaries in a way which is working with Nix packages, and avoid references to `/lib`.
