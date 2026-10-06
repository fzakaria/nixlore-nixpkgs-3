From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 07:36:51 +0000
Message-ID: <570735.rc4192715535@nixpkgs.nixlore.dev>
In-Reply-To: <570735.r5425218489@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev> <570735.r5425218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#discussion_r4192715535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006073651.6QL9pdxCRc7cEwdvOhR7LOZXY9yjNE-IQ-WCZodFX9A@z>

> diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace-fail 'include_dirs=["/usr/include/libdrm"]' 'include_dirs=["${libdrm.dev}/include/libdrm"]'
> +  '';
> +
> +  build-system = [
> +    cython
> +    setuptools
> +    wheel

```suggestion
```
