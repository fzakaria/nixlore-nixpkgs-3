From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Tue, 15 Dec 2015 21:56:58 +0000
Message-ID: <11750.c164909618@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-164909618
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, you're right, I didn't think that through enough. It turns out that `fetchgit` uses `fetchSubmodules = true` by default, but `melpa2nix` wasn't generating the hashes with that option to `nix-prefetch-git`. I will have to regenerate those packages.
