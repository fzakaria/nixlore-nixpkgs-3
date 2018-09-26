From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Wed, 26 Sep 2018 20:36:58 +0000
Message-ID: <47173.c424861061@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424861061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think packages should only link paths if they expect contributions from other packages at runtime, otherwise they shouldn't.

Indeed – packages should be able to load their own data from the prefix that was set during compilation. Only packages that need to be loaded by many other apps should be linked to system path. It might be fine to use global plug-in directory for packages that support plug-ins **temporarily**, but eventually, they should be ported to a wrapper with `symlinkJoin` like e.g. deadbeef.

> We should probably have a more general `AppStream` module than just `metainfo`, there is also stuff that goes in `app-info` and some other places.

Yes, the AppStream specification has a legacy path that would need to be supported as well.

> I think we also want a gtk module, and maybe something for gsettings-schemas?

Those are not a Freedesktop standard but, you are right, we might want to support them. Though on the latter, I keep alternating between accepting that schemas were designed to be global data, and my hate of global state and wanting to eliminate it.

Also, this issue seems to be missing a link to the original freedesktop module: https://github.com/NixOS/nixpkgs/pull/45058
