From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-license-detector: init at 3.0.2
Date: Mon, 28 Oct 2019 12:32:50 +0000
Message-ID: <72141.rc339537533@nixpkgs.nixlore.dev>
In-Reply-To: <72141.patch.3991c60b3754@nixpkgs.nixlore.dev>
References: <72141@nixpkgs.nixlore.dev> <72141.patch.3991c60b3754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72141#discussion_r339537533
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/go-license-detector/default.nix b/pkgs/development/tools/misc/go-license-detector/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "src-d";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "10dc7ra37bj107f4fvlprph2i0af0ma31d5alwz6h9dm3pdpk7xs";
> +  };
> +
> +  modSha256 = "1qidp8y5k1yi68rgm9m678c5kzqd3hxl8hrk32qvw901wm6daz5s";

```suggestion
  modSha256 = "11knn08zsylsyzngahgc7p0b5rmgzdl72nfs6vh6p8jmz28xy71l";
```

```
hash mismatch in fixed-output derivation '/nix/store/ykm1qyal4cybn5hsqc05xva7h3846r8v-go-license-detector-3.0.1-go-modules':
  wanted: sha256:1qidp8y5k1yi68rgm9m678c5kzqd3hxl8hrk32qvw901wm6daz5s
  got:    sha256:11knn08zsylsyzngahgc7p0b5rmgzdl72nfs6vh6p8jmz28xy71l
```
