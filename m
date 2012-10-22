From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix xfce4 panel plugins
Date: Mon, 22 Oct 2012 20:25:54 +0000
Message-ID: <150.c9679143@nixpkgs.nixlore.dev>
In-Reply-To: <150@nixpkgs.nixlore.dev>
References: <150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150#issuecomment-9679143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gigolo fails to configure, because of a reference to /usr/bin/env. You might have it on your system but here it's seen as a source of impurity. The usual solution just to patch it easily: replace by something like ${pkgs.coreutils}/bin/env.

http://hydra.nixos.org/job/nixpkgs/trunk/xfce48.gigolo
