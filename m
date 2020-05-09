From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaec: init at 1.0.4; zopfli: include all headers
Date: Sat, 09 May 2020 01:24:15 +0000
Message-ID: <87205.rc422437049@nixpkgs.nixlore.dev>
In-Reply-To: <87205.patch.d35bcbb4ae0d@nixpkgs.nixlore.dev>
References: <87205@nixpkgs.nixlore.dev> <87205.patch.d35bcbb4ae0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87205#discussion_r422437049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaec/default.nix b/pkgs/development/libraries/libaec/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libaec";
> +  version  = "1.0.4";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.dkrz.de/k202009/libaec/-/archive/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "1rpma89i35ahbalaqz82y201syxni7jkf9892jlyyrhhrvlnm4l2";
> +  };

```suggestion
  src = fetchFromGitLab {
    domain = "gitlab.dkrz.de";
    owner = "k202009";
    repo = "libaec";
    rev = "v${version}";
    sha256 = "1rpma89i35ahbalaqz82y201syxni7jkf9892jlyyrhhrvlnm4l2";
  };
```
