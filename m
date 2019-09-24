From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Tue, 24 Sep 2019 06:23:10 +0000
Message-ID: <67749.rc327443884@nixpkgs.nixlore.dev>
In-Reply-To: <67749@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#discussion_r327443884
X-GitHub-Login: Mic92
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

Maybe a race condition?

```suggestion
    $client->waitUntilSucceeds("iscsistart -i ${initiatorName} -t ${targetName} -g 1 -a server");
```
