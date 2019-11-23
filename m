From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Sat, 23 Nov 2019 13:58:49 +0000
Message-ID: <73934.rc349873877@nixpkgs.nixlore.dev>
In-Reply-To: <73934.patch.fe6dd71f72ad@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev> <73934.patch.fe6dd71f72ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#discussion_r349873877
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -110,17 +110,19 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -    $node1->mustSucceed("cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1");
> -    $node1->mustSucceed("cockroach workload init bank 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
> -    $node1->mustSucceed("cockroach workload run bank --duration=1m 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
> +    node1.succeed(
> +        "cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1"
> +    )
> +    node1.succeed(
> +        "cockroach workload init bank 'postgresql://root\@192.168.1.1:26257?sslmode=disable'"

```suggestion
        "cockroach workload init bank 'postgresql://root@192.168.1.1:26257?sslmode=disable'"
```
