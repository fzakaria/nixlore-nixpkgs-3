From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 21:59:23 +0000
Message-ID: <50855.c440444430@nixpkgs.nixlore.dev>
In-Reply-To: <50855@nixpkgs.nixlore.dev>
References: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-440444430
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing `role_post` actually shouldn't be used here as `gettext` doesn't have a concept of `GETTEXTDATADIRS_FOR_BUILD`, as opposed to eg. `CC_FOR_BUILD` which is used for cross compilation: 
https://github.com/NixOS/nixpkgs/blob/03dc6471c12a0ef505ad8136ce07d47b332f2def/pkgs/development/libraries/gettext/gettext-setup-hook.sh#L5

Just like it's not used in gobject-introspection's setup-hook as there's no concept of `GI_TYPELIB_PATH_FOR_BUILD`:
https://github.com/NixOS/nixpkgs/blob/03dc6471c12a0ef505ad8136ce07d47b332f2def/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L4

Not sure why we're hitting this only with cantarell though.
