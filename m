From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use GTK3 by default where applicable
Date: Wed, 21 Sep 2016 17:05:27 +0000
Message-ID: <18559.c248677296@nixpkgs.nixlore.dev>
In-Reply-To: <18559@nixpkgs.nixlore.dev>
References: <18559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18559#issuecomment-248677296
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist Well, things to do will probably vary wildly from package to package.
A lot probably wouldn't require any changes; also could be a lot of bumping `libcanberra` to gtk3 (gtk3 and `libcanberra_gtk2` are used together a lot for some reason)

Very roughly it can go like this:
1. Open package, look for uses of `gtk{2,3}`, `pygobject{2,3}`, `gtk-sharp-{2_0,3_0}`, `gtkmm{2,3}`, `gtkspell{2,3}`, `gnome{2,3}`, `libcanberra_gtk{2,3}`.
2. Try to identify whether package can use newer gtk (or we can remove unneeded inputs) by looking at nix file, package homepage, bug tracker, etc. 
3. Try to build package with new gtk and look at results.

Hope that helps a bit!
