From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 14:02:30 +0000
Message-ID: <49866.rc232262022@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232180536@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232180536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232262022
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

`license` can be a list. For the purpose of (not) building on Hydra, if any is unfree, we handle that correctly. There is no special handling of multiple free ones, it *should* just work.
