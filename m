From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networkingProxy: port to Python
Date: Wed, 22 Jan 2020 08:21:44 +0000
Message-ID: <78239.rc369420226@nixpkgs.nixlore.dev>
In-Reply-To: <78239.patch.36d1141acd2e@nixpkgs.nixlore.dev>
References: <78239@nixpkgs.nixlore.dev> <78239.patch.36d1141acd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78239#discussion_r369420226
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking-proxy.nix b/nixos/tests/networking-proxy.nix
> @@ -66,46 +66,46 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +      machine3.succeed("env | grep -i rsync_proxy | grep 789")
> +      machine3.succeed("env | grep -i ftp_proxy | grep 101112")
> +      machine3.succeed("env | grep -i no_proxy | grep 131415")
> +      machine3.succeed("su - alice -c 'env | grep -i http_proxy | grep 123'")
> +      machine3.succeed("su - alice -c 'env | grep -i https_proxy | grep 456'")
> +      machine3.succeed("su - alice -c 'env | grep -i rsync_proxy | grep 789'")
> +      machine3.succeed("su - alice -c 'env | grep -i ftp_proxy | grep 101112'")
> +      machine3.succeed("su - alice -c 'env | grep -i no_proxy | grep 131415'")

you perform many succeeds on the same item. In such cases it makes the code readable if you batch them up like this:

```python
machine3.succeed(
    "env | grep -i http_proxy | grep 123"
    "env | grep -i https_proxy | grep 456"
    "env | grep -i rsync_proxy | grep 789"
    ...
)
```
