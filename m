From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia-extractor: init at 2.1_beta2
Date: Mon, 18 Nov 2019 04:01:38 +0000
Message-ID: <73589.rc347194083@nixpkgs.nixlore.dev>
In-Reply-To: <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
References: <73589@nixpkgs.nixlore.dev> <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73589#discussion_r347194083
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/essentia-extractor/default.nix b/pkgs/tools/audio/essentia-extractor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  pname = "essentia-extractor";
> +  version = "2.1_beta2";
> +
> +  src = fetchurl {
> +    url =
> +      "ftp://ftp.acousticbrainz.org/pub/acousticbrainz/essentia-extractor-v${version}-${arch}.tar.gz";
> +    sha256 = "${sha}";

```suggestion
    sha256 = sha;
```
