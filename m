From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-theme depends on gnome-shell
Date: Sat, 14 Sep 2019 13:39:22 +0000
Message-ID: <65779.c531480536@nixpkgs.nixlore.dev>
In-Reply-To: <65779@nixpkgs.nixlore.dev>
References: <65779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65779#issuecomment-531480536
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, `gnome-shell` does not have to be built in order to build `arc-theme` now because it is not listed in any build input attribute. It just uses the `gnome-shell` version attribute, which is available immediately in nixpkgs, without having to build `gnome-shell`.

I have understood that the problem was having to build `gnome-shell` in order to build `arc-theme`, and this has been fixed. @worldofpeace isn't it the case?

**Edit**: Now `gnome-shell` does not have any impact at the build time closure, right?

I have no other idea on how to build `arc-theme` without telling its installer what is the desired version of `gnome-shell`.
