From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 18:13:25 +0000
Message-ID: <602133.rc4917912372@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4917912372
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214181325.2qoMKQsNNL62W73RjFzuZ7JsK2c4eGrdPZ9J5oHCGW8@z>

> diff --git a/pkgs/by-name/op/optee-test/package.nix b/pkgs/by-name/op/optee-test/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ pythonWithPackages ];
> +  buildInputs = [
> +    openssl
> +    optee-client.lib

shouldn't this be without the explicit output?

```suggestion
    optee-client
```
