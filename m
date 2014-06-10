From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3/nautilus cannot browse smb:// paths
Date: Tue, 10 Jun 2014 07:45:06 +0000
Message-ID: <2880.c45583111@nixpkgs.nixlore.dev>
In-Reply-To: <2880@nixpkgs.nixlore.dev>
References: <2880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2880#issuecomment-45583111
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gvfs is not compiled with samba support. It should be enough to set lightWeight = false in the gnome 3.12 gvfs override: https://github.com/NixOS/nixpkgs/blob/a013d00448d70970f26cc36bb37872b9cd7eff1a/pkgs/desktops/gnome-3/3.12/default.nix#L119
