From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 08:25:08 +0000
Message-ID: <39336.c383494869@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383494869
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thanks a lot for doing that bump! I'll soon give this a try as well :-)

I recently filed https://github.com/facebook/osquery/pull/4267 adding support for NixOS to `tools/get_platform.py`, mainly for building osquery outside the sandbox (as `/etc/os-release` shouldn't be accessible from the sandbox anyways), but this might help upstreaming some other patches as well, and also get some insight in the "quite odd dependency management" mentioned there - for example, we use `sqlite` from nixpkgs instead of the one from `third-party`.

Can you set `OSQUERY_PLATFORM` instead of applying `pkgs/tools/system/osquery/platform-nixos.patch`?
