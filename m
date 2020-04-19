From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Sun, 19 Apr 2020 12:27:20 +0000
Message-ID: <83166.c616121766@nixpkgs.nixlore.dev>
In-Reply-To: <83166@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#issuecomment-616121766
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @gravndal already noted the `tmpfiles` change is problematic and could cause severe regressions (I didn't update yet, but I'd imaging many applications might crash and/or missbehave due to this).

See also #85552.
I think this should be fixed (I would recommend to drop `systemd-tmpfiles` and only create the directory in `preStart` if it doesn't already exist) or reverted ASAP to reduce the impact.
