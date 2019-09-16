From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Mon, 16 Sep 2019 20:10:29 +0000
Message-ID: <68921.rc324863180@nixpkgs.nixlore.dev>
In-Reply-To: <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r324863180
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pastel/default.nix b/pkgs/applications/misc/pastel/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pastel";
> +  version = "v0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "sharkdp";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
