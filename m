From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.glusterfs: port to python
Date: Sun, 24 Nov 2019 00:42:07 +0000
Message-ID: <74003.rc349897271@nixpkgs.nixlore.dev>
In-Reply-To: <74003.patch.3a38343576c1@nixpkgs.nixlore.dev>
References: <74003@nixpkgs.nixlore.dev> <74003.patch.3a38343576c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74003#discussion_r349897271
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/glusterfs.nix b/nixos/tests/glusterfs.nix
> @@ -39,27 +39,27 @@ in {
> [...]
> +    server1.wait_for_unit("glusterd.service")
> +    server2.wait_for_unit("glusterd.service")
>  
>      # establish initial contact
> -    $server1->succeed("sleep 2");
> -    $server1->succeed("gluster peer probe server2");
> -    $server1->succeed("gluster peer probe server1");
> +    server1.succeed("sleep 2")

is there any `wait_for_open_port` we can do here instead?
