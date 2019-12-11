From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: do not force the session
Date: Wed, 11 Dec 2019 12:47:39 +0000
Message-ID: <75489.c564524523@nixpkgs.nixlore.dev>
In-Reply-To: <75489@nixpkgs.nixlore.dev>
References: <75489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75489#issuecomment-564524523
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Comment out the whole script to avoid the current problems you mean?

While the problem doesn't exist because defaultSession is `null` in https://github.com/NixOS/nixpkgs/pull/53843, it's not exactly right retrospective to what was discovered. Nix is lazy so you can just comment where the derivation is used (the exact block you've touched in the diff).
