From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Thu, 23 May 2019 12:30:26 +0000
Message-ID: <18457.c495198374@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-495198374
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit as explained in the mail linked in my comment, 3d guest support is pretty much broken in virtualbox upstream too, and fixing that is far down on Oracle's priority list:
> In fact, as soon as I get round to it I will disable 3D support for
Fedora guests altogether, as it is not reliable.

On top of that, it's probably not really possible to run it in NixOS either, due to it not supporting libglvnd.

I guess this would need to be fixed upstream first.

I opened https://github.com/NixOS/nixpkgs/pull/61944 which changes virtualboxGuestAdditions to not install VBoxOGL.so, with a comment on why.
