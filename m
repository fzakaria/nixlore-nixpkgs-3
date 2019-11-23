From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Sat, 23 Nov 2019 14:13:42 +0000
Message-ID: <73934.rc349874385@nixpkgs.nixlore.dev>
In-Reply-To: <73934.rc349874345@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev> <73934.rc349874345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#discussion_r349874385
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

I'm not sure. I get a lot of
```
node2 # [   47.361925] cockroach[743]: W191123 14:11:14.135297 110 vendor/google.golang.org/grpc/clientconn.go:1304  grpc: addrConn.createTransport failed to connect to {192.168.1.1:26257 0  <nil>}. Err :connection error: desc = "transport: Error while dialing cannot reuse client connection". Reconnecting...
```
Not sure when / if this converges.
