From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Tue, 11 Mar 2025 16:49:28 +0000
Message-ID: <81418.c2715049430@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2715049430
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think arch has a group package for kali but here's a list of existing groups:
https://archlinux.org/groups/
Since it's been asked, PKGBUILD files can identify themselves as part of a group: https://gitlab.archlinux.org/archlinux/packaging/packages/breeze/-/blob/main/PKGBUILD?ref_type=heads#L41
If we were to implement something like this, we probably wouldn't tag packages as part of a group and then deep search for them IMO. Just define a list somewhere.

Black Arch has categories but IDK if you can just `pacman -S <whole-category>`
https://www.blackarch.org/crypto.html

---

IMO nix-security-box does a solid job. Maybe the repo could be adjusted to just provide packages in an agnostic way which can be fed into `environment.systemPackages`, `home.packages` for home-manager, or `nativeBuildInputs` for a nix shell. But otherwise I think it pretty much covers the desire for a bunch of security tooling in one go.

People are welcome to create a new repo that either provides a list of packages you can install or maybe throws a load of packages into a single `linkFarm` or something, but I'm not sure we should maintain a tracker of default kali tools inside of nixpkgs.
