From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Thu, 22 Feb 2018 09:53:28 +0000
Message-ID: <28833.c367626988@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-367626988
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@palmeida both sounds sensible, I'd either go with something like `mode = "relative-symlink"` or the `mode = "0644"` ”workaround”. It seems like [setup-etc.pl](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/system/etc/setup-etc.pl) is also involved somehow, as there's an undocumented `"direct-symlink"` mode in it.

@palmeida can you / do you want to implement one of your solutions?

Otherwise I'd provide a PR, and for me, I'd go with option 2. While Option 1 seems to be cleaner, I don't think there are many other cases where you really need relative links (accesses from outside of the OS is the only thing I could think of — tried to judge how many of the existing `mode` assignments are actually to work around the absolute link issue, but not sure), I don't feelt too confident in writing proper bash or perl, a copy will just work fine and in combination with a comment saying we're doing this to avoid the absolute symlink and not for achieving the actual mode or mutability, it should be ok and make things work with minimal effort.
