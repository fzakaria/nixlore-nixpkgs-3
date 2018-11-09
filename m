From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 08:59:57 +0000
Message-ID: <49866.rc232180536@nixpkgs.nixlore.dev>
In-Reply-To: <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232180536
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -1,12 +1,173 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  outputs = [ "out" "lib" "dev" "doc" "client" "man" ];
> +
> +  meta = {
> +    homepage = https://ceph.com/;
> +    description = "Distributed storage system";
> +    license = licenses.lgpl21;

The license situation appears to have become a bit more complex since last I checked... Can you make sure this is still true?

https://github.com/ceph/ceph/blob/master/COPYING
