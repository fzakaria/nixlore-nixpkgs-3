From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 13:04:42 +0000
Message-ID: <26250.c305180144@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305180144
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Argh, I have believed that on i686 we just use `opengl-driver` and have assumed that before but [you are correct](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/default.nix#L72). I'll check some code just in case I have implemented my assumptions. Thanks for noticing.

EDIT: seems everything is okay on my side. BTW (offtop) I work now on a PoC of generalizing `/run/opengl-driver`, GTK engine paths, Sane drivers and other `LD_LIBRARY_PATH`-like things to `/run/current-system/${system}-lib`. I'll post it when I have something initially working to ask if this is interesting.
