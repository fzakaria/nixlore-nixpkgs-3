From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango-querymodules > '/etc/pango/pango.modules'
Date: Tue, 23 Jun 2020 12:11:48 +0000
Message-ID: <83298.c648105276@nixpkgs.nixlore.dev>
In-Reply-To: <83298@nixpkgs.nixlore.dev>
References: <83298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83298#issuecomment-648105276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be using a pango shipped with the game because pango in Nixpkgs does not even have the code for loading the modules: https://github.com/GNOME/pango/commit/7d30b3f91958a3ff45ee2b8e5de2b6186cadfb72 So hopefully, it would also contain `pango-querymodules` or something.

I would try extracting the archive and looking how pango is linked (and trying to replace it with system one if it is dynamically linked, hoping ABI did not change).

But I doubt it will work on any other distro without work.
