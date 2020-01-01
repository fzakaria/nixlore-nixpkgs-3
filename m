From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.18.1 -> 1.19.0
Date: Wed, 01 Jan 2020 12:55:58 +0000
Message-ID: <75173.rc362321710@nixpkgs.nixlore.dev>
In-Reply-To: <75173.rc362321629@nixpkgs.nixlore.dev>
References: <75173@nixpkgs.nixlore.dev> <75173.rc362321629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75173#discussion_r362321710
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netdata.nix b/nixos/tests/netdata.nix
> @@ -25,6 +25,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>  
>      # check if the netdata main page loads.
>      netdata.succeed("curl --fail http://localhost:19999/")
> +    netdata.succeed("sleep 4")

without `sleep 4` - error:
```
netdata: waiting for success: curl -s http://localhost:19999/api/v1/data\?chart=users.preads | jq -e '[.data[range(10)][.labels | indices("root")[0]]] | add | . > 0'
netdata # parse error: Invalid numeric literal at line 1, column 6
```
