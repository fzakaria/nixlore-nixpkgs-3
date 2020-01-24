From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fluidasserts: 20.1.28253 -> 20.1.33141
Date: Fri, 24 Jan 2020 03:31:17 +0000
Message-ID: <78401.rc370461358@nixpkgs.nixlore.dev>
In-Reply-To: <78401.patch.160159c4ea51@nixpkgs.nixlore.dev>
References: <78401@nixpkgs.nixlore.dev> <78401.patch.160159c4ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78401#discussion_r370461358
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-storage-file-share/default.nix b/pkgs/development/python-modules/azure-storage-file-share/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    azure-core
> +    cryptography
> +    msrest
> +  ];
> +
> +  # requires checkout from monorepo
> +  doCheck = false;

just cause I'm paranoid with azure namespacing
```suggestion
  doCheck = false;
  pythonImportsCheck = [
    "azure.core"
    "azure.storage"
  ];
```
