From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Thu, 02 Apr 2020 22:35:41 +0000
Message-ID: <73934.rc402635275@nixpkgs.nixlore.dev>
In-Reply-To: <73934.rc402616880@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev> <73934.rc402616880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#discussion_r402635275
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -110,17 +112,13 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -    $node1->mustSucceed("cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1");
> -    $node1->mustSucceed("cockroach workload init bank 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
> -    $node1->mustSucceed("cockroach workload run bank --duration=1m 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
> +    for node in node1, node2, node3:
> +        node.start()
> +        node.wait_for_unit("cockroachdb")
> +    node1.succeed(
> +        "cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1"

nice catch! However, ~~I still don't get the servers to sync together.~~ It did eventually succeed!
