From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Thu, 25 Jan 2018 10:28:30 +0000
Message-ID: <34231.rc163802931@nixpkgs.nixlore.dev>
In-Reply-To: <34231.rc163801609@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev> <34231.rc163801609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#discussion_r163802931
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +  patches = [
> +    ./no-ldconfig.patch
> +  ];
> +
> +  postPatch = ''
> +    # Determinism
> +    substituteInPlace "Lib/py_compile.py" --replace "source_stats['mtime']" "(1 if 'DETERMINISTIC_BUILD' in os.environ else source_stats['mtime'])"

```bash
substituteInPlace "Lib/py_compile.py" --replace "invalidation_mode=PycInvalidationMode.TIMESTAMP):" "invalidation_mode=(PycInvalidationMode.CHECKED_HASH if 'DETERMINISTIC_BUILD' in os.environ else PycInvalidationMode.TIMESTAMP)):"
```
 would probably be better
