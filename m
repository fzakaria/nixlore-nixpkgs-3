From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Mon, 30 Sep 2019 12:10:42 +0000
Message-ID: <67749.rc329542405@nixpkgs.nixlore.dev>
In-Reply-To: <67749.rc327443884@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev> <67749.rc327443884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#discussion_r329542405
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iscsi.nix b/nixos/tests/iscsi.nix
> @@ -0,0 +1,94 @@
> [...]
> +    $server->succeed("targetcli iscsi/${targetName}/tpg1/acls/ create ${initiatorName}");
> +
> +    $server->succeed("targetcli iscsi/${targetName}/tpg1/luns create storage_object=/backstores/fileio/image1");
> +    $server->succeed("targetcli iscsi/${targetName}/tpg1/luns create storage_object=/backstores/block/image2");
> +
> +    # Check client login
> +    $client->waitForUnit("multi-user.target");
> +    $client->succeed("iscsistart -i ${initiatorName} -t ${targetName} -g 1 -a server");

`iscsistart` connects manually to the server (target). It is required to create new iSCSI provided block devices on the client ("/dev/sda" and "/dev/sdb" in this case). The message `session exists` means that the connect worked only half way at the first try (it somehow connected to the target but still failed).
