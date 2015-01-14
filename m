From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] network-manager: update to 1.0.0
Date: Wed, 14 Jan 2015 00:10:52 +0000
Message-ID: <5754.c69847236@nixpkgs.nixlore.dev>
In-Reply-To: <5754@nixpkgs.nixlore.dev>
References: <5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5754#issuecomment-69847236
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

> Also can't you just use networkmanagerapplet as build input for plugins etc. instead of that libnm-gtk? The plugins derivations are not needed in networkmanagerapplet.

Those symlink lines caused a dependency cycle, because each of those plugins depend on libnm-gtk.so, which is also built as part of networkmanagerapplet.

> Those symlinks are done in nixos and I think should be just removed from this expression, not even commented out.

Ah, I thought the *.so were `dlopen`ed. I can just nuke those, then. Any strong feelings about keeping the two packages split up, or should we just keep it as one package?
