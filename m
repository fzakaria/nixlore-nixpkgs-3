From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: Use absolute shared library paths
Date: Fri, 22 Jan 2016 22:19:42 +0000
Message-ID: <12558.c174071002@nixpkgs.nixlore.dev>
In-Reply-To: <12558@nixpkgs.nixlore.dev>
References: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558#issuecomment-174071002
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: The GIR file has an absolute path, but not the shared libraries referenced in `<namespace shared-library="...">`, thus all of the dependencies of the typelib have to be in `LD_LIBRARY_PATH` or added with other hacks like for example [this one](https://github.com/NixOS/nixpkgs/blob/ecc48af0ce20e24a7e4d56e663f5752d69384644/pkgs/desktops/gnome-3/3.18/core/caribou/default.nix#L23).
