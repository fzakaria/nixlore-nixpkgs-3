From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: init at v5.9.16
Date: Sun, 02 Jun 2019 01:26:19 +0000
Message-ID: <62215.rc289623210@nixpkgs.nixlore.dev>
In-Reply-To: <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
References: <62215@nixpkgs.nixlore.dev> <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62215#discussion_r289623210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/igprof/default.nix b/pkgs/development/tools/misc/igprof/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "igprof";
> +  version = "5.9.16";
> +
> +  src = fetchFromGitHub {
> +    owner  = pname;
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "0glpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";

I'm getting a hash mismatch here:

```
hash mismatch in fixed-output derivation '/nix/store/db6iz0272sx2iszx3s1813m677g92y8m-source':
  wanted: sha256:0glpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x
  got:    sha256:0rx3mv8zdh9bmcpfbzkib3d52skzfr8600gh5gv21wcsh50jnifx
```
