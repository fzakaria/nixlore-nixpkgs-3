From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sat, 19 Apr 2014 08:41:55 +0000
Message-ID: <247.c40864219@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-40864219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: XDG spec for icons (and maybe others) requires to check the mtime of each top-level icon directory every five seconds as a way to detect of changes. Unfortunately, that's useless for us, as we use nix-store dirs, where the mtime values are always the same.
