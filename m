From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 18:13:25 +0000
Message-ID: <602133.rc4917912372@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.9ffe2aaa6d1c@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.9ffe2aaa6d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4917912372
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214181325.Bo5Y_fJHAx3eWvQBYMBcr64F6h_1Wl-JmcOzdyICtBs@z>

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
