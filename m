From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd fails to cross-compile
Date: Thu, 03 Jan 2019 13:14:20 +0000
Message-ID: <53207.c451139366@nixpkgs.nixlore.dev>
In-Reply-To: <53207@nixpkgs.nixlore.dev>
References: <53207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53207#issuecomment-451139366
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more closely, I see a few things of note.

First, pkgs/development/tools/build-managers/meson/default.nix compares stdenv.buildPlatform to stdenv.hostPlatform to determine if cross compilation is happening.  However, meson is a build tool.  It drives compilation *on* the host for a *target*.  So shouldn't there be a comparison of hostPlatform against targetPlatform to determine if cross compilation is happening?

Second, when pkgs/development/tools/build-managers/meson/default.nix writes out the cross-file.conf (as it *always* does - it just doesn't always use it) it finds "" as all of the targetPrefixes so the commands it writes out are like "cc", "ar", etc.  I don't understand why the targetPrefix is not set correctly.
