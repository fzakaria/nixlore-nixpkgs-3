From: "bluesquall" <bluesquall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luks encryption manual on homepage not correct
Date: Tue, 18 Jan 2022 20:54:06 +0000
Message-ID: <87153.c1015825236@nixpkgs.nixlore.dev>
In-Reply-To: <87153@nixpkgs.nixlore.dev>
References: <87153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87153#issuecomment-1015825236
X-GitHub-Login: bluesquall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recreated this problem today while I was reconfiguring a Surface Go.

It looks like `cryptsetup luksFormat …` has a side-effect of removing the endpoints under `/dev/disk/by-uuid/` and `/dev/disk/by-label/`. As @parsifallo noted, the `partuuid` endpoint remains, so that is one workaround. At least on my machine, the `partlabel` endpoint also persists after `luksFormat`, and that’s the one I tend to operate with, especially when I want something repeatable for automation (e.g., the [preinstall script](https://github.com/bluesquall/kauhale/blob/main/os/preinstall) in my NixOS config & dotfiles repo).

I’ll circle back after I finish reconfiguring this machine to see about a PR to update the docs.
