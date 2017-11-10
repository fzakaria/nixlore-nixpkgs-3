From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startplasmacompositor and Applications Launcher: Cannot mix incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Fri, 10 Nov 2017 17:03:20 +0000
Message-ID: <31483.c343529384@nixpkgs.nixlore.dev>
In-Reply-To: <31483@nixpkgs.nixlore.dev>
References: <31483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31483#issuecomment-343529384
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may be able to identify which packages needs to be reinstalled with `nix-store -q --referrers /nix/store/*-qt*-5.9.2` after `nix-collect-garbage -d`, or you may reinstall everything that has changed with `nix-env -u --always`.
