From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Sat, 23 Nov 2019 14:14:41 +0000
Message-ID: <73934.rc349874410@nixpkgs.nixlore.dev>
In-Reply-To: <73934.rc349874345@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev> <73934.rc349874345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#discussion_r349874410
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -110,17 +110,19 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +        "cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1"
> +    )
> +    node1.succeed(
> +        "cockroach workload init bank 'postgresql://root@192.168.1.1:26257?sslmode=disable'"
> +    )
> +    node1.succeed(
> +        "cockroach workload run bank --duration=1m 'postgresql://root@192.168.1.1:26257?sslmode=disable'"
> +    )

Can we somehow orchestrate the initial cluster join from the VM driver? Does this make any sense?
