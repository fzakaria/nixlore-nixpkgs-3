From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Sun, 27 Dec 2026 14:46:29 +0000
Message-ID: <570131.rc5066849584@nixpkgs.nixlore.dev>
In-Reply-To: <570131.rc5063949817@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.rc5063949817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r5066849584
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227144629.C4mNS_04dRKBQsur9ka0ItVUo1luVQJgINZvfO8VC2M@z>

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -53,6 +53,21 @@
> [...]
> +
> +    virtualisation.emptyDiskImages = [ 64 ];
> +    virtualisation.fileSystems."/.rw-etc" = {
> +      device = "/dev/vdb";
> +      fsType = "ext4";
> +      autoFormat = true;
> +      neededForBoot = true;
> +    };

Ah, yep with the setup you reviewed it would make sense to do so.

However, the point of my test is to ensure that my fix doesn't regress and that involves _something_ having persistence so I can check that /etc data is retained between reboots when you've got a separate `/.rw-etc` mount.

What I've done, which hopefully still suffices is:
- I made `/` tmpfs (I believe that's what `virtualisation.diskImage = null;` does under the hood to my knowledge?) 
-  Kept the `/.rw-etc` persistent.

Which is essentially the same thing as what you wanted I think: Don't double up on disks unnecssarily.

Let me know if you still have qualms with what I've got though and I'll make changes.
