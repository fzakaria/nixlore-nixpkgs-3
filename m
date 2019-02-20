From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Wed, 20 Feb 2019 20:56:59 +0000
Message-ID: <56099.rc258672286@nixpkgs.nixlore.dev>
In-Reply-To: <56099.rc258623232@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.rc258623232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258672286
X-GitHub-Login: matthiasbeyer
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

I guess:

```
$ ./result/bin/dasht
./result/bin/dasht: line 75: dasht-docsets: command not found
dasht: '' docsets not installed so '' not searched
```
