From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Fri, 15 May 2020 17:10:35 +0000
Message-ID: <87865.rc425937152@nixpkgs.nixlore.dev>
In-Reply-To: <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev> <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#discussion_r425937152
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/stable.nix b/pkgs/development/python-modules/vdirsyncer/stable.nix
> @@ -1,27 +1,53 @@
> [...]
> +}:
>  
>  # Packaging documentation at:
>  # https://github.com/pimutils/vdirsyncer/blob/0.16.7/docs/packaging.rst
> -python3Packages.buildPythonApplication rec {
> +buildPythonPackage rec {
>    version = "0.16.7";
>    pname = "vdirsyncer";

```suggestion
  pname = "vdirsyncer";
  disabled = isPy27;
```
