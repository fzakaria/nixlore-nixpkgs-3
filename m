From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sun, 24 Apr 2016 12:52:21 +0000
Message-ID: <14901.c213952223@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213952223
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that there are two of them (FreeDesktop and lsb_release documentation "standard"), and they are incompatible if I understood correctly D: By "incompatible" I mean that FreeDesktop proposes `/etc/os-release` and [lsb_release(1)](http://linux.die.net/man/1/lsb_release) expects to find `/etc/lsb-release` or `/etc/*-release` for non-LSB-compatible distributions. When it picks `/etc/os-release` it fails to parse it, and my example above was purely by luck: `/etc/nixos-release` was returned first by `find`, looking at the utility's source.
