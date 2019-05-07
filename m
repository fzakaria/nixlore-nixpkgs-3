From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3cat init at 0.5
Date: Tue, 07 May 2019 22:20:38 +0000
Message-ID: <61107.rc281851588@nixpkgs.nixlore.dev>
In-Reply-To: <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
References: <61107@nixpkgs.nixlore.dev> <61107.patch.9e9996ad1a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61107#discussion_r281851588
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mp3cat/default.nix b/pkgs/tools/audio/mp3cat/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tomclegg";
> +    repo = "mp3cat";
> +    rev = version;
> +    sha256 = "0n6hjg2wgd06m561zc3ib5w2m3pwpf74njv2b2w4sqqh5md2ymfr";
> +  };
> +
> +  configurePhase = ''export PREFIX=$out'';

```suggestion
  makeFlags = [
    "PREFIX=${placeholder ''out''}"
    "CC:=$(CC)"
  ];
```
