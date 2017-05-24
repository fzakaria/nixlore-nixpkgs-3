From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: remove `onShutdown` option
Date: Wed, 24 May 2017 16:00:40 +0000
Message-ID: <26008.c303770018@nixpkgs.nixlore.dev>
In-Reply-To: <26008@nixpkgs.nixlore.dev>
References: <26008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26008#issuecomment-303770018
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing that. It might make sense to implement this, though. :) I have some bugfixes for the module coming up anyway due to (not configurable) VM suspend on host shutdown.

The problem is that on suspend, libvirtd saves the full path to the qemu exectuable in the nix store with which the VM was initially started. On host boot, this store path might have been garbage collected already i.e. if the VM has already been running since a few host system generations.
