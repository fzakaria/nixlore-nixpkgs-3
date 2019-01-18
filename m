From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-storage-python
Date: Fri, 18 Jan 2019 16:08:52 +0000
Message-ID: <54261.rc249097637@nixpkgs.nixlore.dev>
In-Reply-To: <54261.patch.96c408b7708d@nixpkgs.nixlore.dev>
References: <54261@nixpkgs.nixlore.dev> <54261.patch.96c408b7708d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54261#discussion_r249097637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-storage-blob/default.nix b/pkgs/development/python-modules/azure-storage-blob/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    azure-common
> +    azure-storage-common
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
For the other packages too.
