From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebkit: fix path for libgdk-x11-2.0, it's in gtk2 apparently
Date: Mon, 29 Apr 2019 17:07:22 +0000
Message-ID: <60420.c487662773@nixpkgs.nixlore.dev>
In-Reply-To: <60420@nixpkgs.nixlore.dev>
References: <60420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60420#issuecomment-487662773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue seems to have been there from the time Qt 5 was added,

https://github.com/NixOS/nixpkgs/pull/1082/files#diff-985f9487cb048c1700c2b1383412c7f6R21

It was probably taken from Qt 4. Most likely, whoever did the Qt packaging is not very familiar with GLib ecosystem and confused `gdk` (which has always been part of `gtk`) with `gdk-pixbuf`.

Maybe even better would be removing the NSplugin support from qtwebkit, allowing us to drop the `gtk2` dependency. And we should do the same in webkitgtk – we [disabled it by default](https://github.com/NixOS/nixpkgs/commit/cfcb02214efccc1c4bdc5730b2b69f1b2953d395#diff-4f8047132dd1d49e3f9d07b835f7b163) a while ago.
