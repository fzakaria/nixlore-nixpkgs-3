From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build poppler
Date: Fri, 12 Sep 2014 07:44:18 +0000
Message-ID: <4029.c55371350@nixpkgs.nixlore.dev>
In-Reply-To: <4029@nixpkgs.nixlore.dev>
References: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029#issuecomment-55371350
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chroot is the only way to isolate the environment. Outside of a chroot there can be anything that can go wrong. Nix can be configured to always build in a chroot. It's not enabled by default because on non-nixos it requires a couple of configurations, not much though.

However the fact that poppler is able to detect the system-wide qt is something weird @vcunat anyway. Perhaps nix-build is using some non-nix binaries like pkg-config or gcc or whatelse.
