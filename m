From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networkingProxy: port to Python
Date: Wed, 22 Jan 2020 12:05:25 +0000
Message-ID: <78239.rc369522322@nixpkgs.nixlore.dev>
In-Reply-To: <78239.patch.36d1141acd2e@nixpkgs.nixlore.dev>
References: <78239@nixpkgs.nixlore.dev> <78239.patch.36d1141acd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78239#discussion_r369522322
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking-proxy.nix b/nixos/tests/networking-proxy.nix
> @@ -66,46 +66,46 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
>        # no proxy at all
> -      print $machine->execute("env | grep -i proxy");
> -      print $machine->execute("su - alice -c 'env | grep -i proxy'");
> -      $machine->mustFail("env | grep -i proxy");
> -      $machine->mustFail("su - alice -c 'env | grep -i proxy'");
> +      print(machine.execute("env | grep -i proxy"))
> +      print(machine.execute("su - alice -c 'env | grep -i proxy'"))
> +      machine.fail("env | grep -i proxy")

```suggestion
      assert "proxy" not in `machine.succeed("env")
```
