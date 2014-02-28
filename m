From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Fri, 28 Feb 2014 17:06:04 +0000
Message-ID: <1828.c36371980@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36371980
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least part of the problem with NetworkManager+openresolv is that NetworkManager resets the environment before running `resolvconf`. The `resolvconf` script should be wrapped anyway, for purity (it uses coreutils). I'm testing a patch now.
