From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error on nix-env -u after channel update
Date: Mon, 12 Oct 2015 06:12:15 +0000
Message-ID: <10337.c147298743@nixpkgs.nixlore.dev>
In-Reply-To: <10337@nixpkgs.nixlore.dev>
References: <10337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10337#issuecomment-147298743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That package is trying to use `builtins.replaceStrings` which only became available with nix-1.10, so you need to upgrade it to evaluate it.
