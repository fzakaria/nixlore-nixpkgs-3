From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Tue, 31 Dec 2013 08:08:51 +0000
Message-ID: <1432.c31387212@nixpkgs.nixlore.dev>
In-Reply-To: <1432@nixpkgs.nixlore.dev>
References: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432#issuecomment-31387212
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably use nix's multiple-outputs feature for this.
That way you don't need a new derivation. Building the kernel will then give some kernel-3.x.y-tools output as a byproduct, which seems the nicest solution.

Of course there's nothing wrong with busybox, but I only need that on an initrd, not on my normal system :)
