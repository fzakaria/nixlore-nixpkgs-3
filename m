From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Sat, 26 Jan 2019 19:22:57 +0000
Message-ID: <35364.c457857929@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-457857929
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is really strange, as this is/was my main use case as well and I'm quite sure I tested that, as host acces to /etc/os-release is the main thing this PR is about 

very strange.

> If that's copied correctly then I'd argue that the first one looks odd, as it seems absolute. Will that really go to the container's nix store and not the host's nix store?

`/var/lib/containers/db2/etc/static` is absolute, all other links in `/var/lib/containers/db2/etc` are relative to `/var/lib/containers/db2/etc/static`. 

How can `/var/lib/containers/db2/etc/static` be relative? Relative to what?
