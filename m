From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 13:08:15 +0000
Message-ID: <39057.c381985840@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-381985840
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar this late binding sort of thing is *what we already have* by making applications look in non-store (search) paths. The user and system profile are the most common applications of this.

I suppose a better solution to this issue would be to prevent the cache files from being created in the first place. [gnome-mpv does this already](https://github.com/NixOS/nixpkgs/blob/bbbbbbc349550cf53c2d14318c18727fbfa9a783/pkgs/applications/video/gnome-mpv/default.nix#L25). Maybe a more aggressive solution like symlinking `gtk-update-icon-cache` to `${coreutils}/bin/true` (and making the real thing available some other way for when it actually *is* needed) would be appropriate.
