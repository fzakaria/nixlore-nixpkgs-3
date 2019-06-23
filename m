From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 23 Jun 2019 17:03:47 +0000
Message-ID: <63692.rc296489900@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.e2e80a141ced@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.e2e80a141ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r296489900
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vpqqc4nff6658nyvzz3hr0mvdwr97x1wbvndjn78n54y91s4wms";
> +  };
> +
> +  postPatch = ''
> +    substitute ./entrypoint2/__init__.py ./entrypoint2/__init__.py \

```suggestion
    substituteInPlace ./entrypoint2/__init__.py \
```
