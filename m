From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeronet: init at 0.6.0
Date: Thu, 23 Nov 2017 11:39:49 +0000
Message-ID: <31910.rc152779566@nixpkgs.nixlore.dev>
In-Reply-To: <31910.patch.96e458022cb4@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev> <31910.patch.96e458022cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910#discussion_r152779566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zeronet/default.nix b/pkgs/applications/networking/zeronet/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "ZeroNet";
> +    rev = "v${version}";
> +    sha256 = "0qzfm4k63rfxqz72c70d67yrp8jdndsfm891k0drd0prr0fm2fhw";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ gevent msgpack ];
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

```
format = "other";
buildPhase = ":";
```
The `phases` should typically not be touched as you may loose phases that are relevant.
