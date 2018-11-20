From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 23:03:11 +0000
Message-ID: <50855.c440460531@nixpkgs.nixlore.dev>
In-Reply-To: <50855@nixpkgs.nixlore.dev>
References: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-440460531
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so gobject-introspection's envHook might actually cause problems for cross compilation, at least when combined with `wrapGAppsHook`, as stuff in `nativeBuildInput` could end up in the wrappers.

While gettext should probably be safe, as that's all done at compile time?
