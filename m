From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Mon, 30 Sep 2019 09:43:18 +0000
Message-ID: <67749.rc329491946@nixpkgs.nixlore.dev>
In-Reply-To: <67749.rc327443884@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev> <67749.rc327443884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#discussion_r329491946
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

Is the command necessary after all or what does:

```
iscsistart: initiator reported error (15 - session exists)
```

mean?
