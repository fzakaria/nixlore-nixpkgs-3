From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains-ng: init at 4.14
Date: Thu, 29 Aug 2019 17:05:35 +0000
Message-ID: <67688.rc319177144@nixpkgs.nixlore.dev>
In-Reply-To: <67688.patch.07eddf45ac00@nixpkgs.nixlore.dev>
References: <67688@nixpkgs.nixlore.dev> <67688.patch.07eddf45ac00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67688#discussion_r319177144
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "03wk2xpxwc7kwlq6z9jf9df1vlh6p0dn0kf826fh1k7nfaa8c4py";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  name = "proxychains-ng-${version}";
> +  version = "4.14";
> +
> +  src = proxychains-ng-src-4-14;

```suggestion
  src = fetchFromGitHub {
    owner = "rofl0r";
    repo = "proxychains-ng";
    rev = "e895fb713ac1c1e92ee0795645f220573181c6fb";
    sha256 = "03wk2xpxwc7kwlq6z9jf9df1vlh6p0dn0kf826fh1k7nfaa8c4py";
  };
```

Looks much more idomatic.
