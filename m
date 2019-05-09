From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Thu, 09 May 2019 06:24:22 +0000
Message-ID: <60456.c490760508@nixpkgs.nixlore.dev>
In-Reply-To: <60456@nixpkgs.nixlore.dev>
References: <60456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60456#issuecomment-490760508
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk3 and gobject-introspection need to be added to propagatedBuildInputs (or maybe nativeBuildInputs for gobject-introspection) and `GI_TYPELIB_PATH` needs to be set in the wrapper. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/rednotebook/default.nix for an example.

Also, this package should probably be switched to using Python 3, since it is now supported.
