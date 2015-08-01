From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sat, 01 Aug 2015 11:47:52 +0000
Message-ID: <247.c126905919@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-126905919
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's problem. You should not restart gnome-shell to see them in the
activities. It's not a problem of icons. It's that apps are not shown until
gnome is restarted. That's probably because nix-env substitutes the
symlink, while gnome is still watching the old directory.

On Fri, Jul 31, 2015 at 7:47 PM, Jascha Geerds notifications@github.com
wrote:

> @lethalman https://github.com/lethalman 1ce5c96
> https://github.com/NixOS/nixpkgs/commit/1ce5c9683656f4aabe316f59cdafa74a7ce1b123
> should also fix missing icons for user installed applications (via nix-env).
> Did you test it?
> 
> I just installed _dwb_ and _midori_ in my environment. The first
> application ships an icon under $out/share/pixmaps and the latter one
> $out/share/icons/hicolor. Both are working for me. Don't forget to
> restart gnome shell
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/247#issuecomment-126769535.

## 

NixOS Linux http://nixos.org
