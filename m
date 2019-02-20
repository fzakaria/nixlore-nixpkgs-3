From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Wed, 20 Feb 2019 18:43:37 +0000
Message-ID: <56099.rc258623232@nixpkgs.nixlore.dev>
In-Reply-To: <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258623232
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "sunaku";
> +    repo   = "dasht";
> +    rev    = "v${version}";
> +    sha256 = "0d0pcjalba58nvxdgn39m4b6n9ifajf3ygyjaqgvzwxzgpzw0a60";
> +  };
> +
> +  propagatedBuildInputs = [

I think propagatedBuildInputs only make sense for libaries and build tools, not for executables meant to be installed with nix-env for example. If these packages are needed at runtime, consider wrapping instead.

```
$  nix-env -i /nix/store/prahx852k14la32dy0rcw7mm5jqzprkw-dasht-2.3.0
installing 'dasht-2.3.0'
building '/nix/store/rg3xjdyjww53dy66gmhrix91blqdxvgr-user-environment.drv'...
created 347 symlinks in user environment
$  dasht ps1                                                            
/home/symphorien/.nix-profile/bin/dasht: line 94: w3m: command not found
/home/symphorien/.nix-profile/bin/dasht-query-exec: line 108: sqlite3: command not found
/home/symphorien/.nix-profile/bin/dasht-query-exec: line 135: exec: sqlite3: not found
dasht: 'ps1' not found in 1 docsets matching '.*'
kill: usage: kill [-s sigspec | -n signum | -sigspec] pid | jobspec ... or kill -l [sigspec]
```
