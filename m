From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tre-command: init at 0.2.2
Date: Sun, 03 Nov 2019 21:04:18 +0000
Message-ID: <72738.rc341872342@nixpkgs.nixlore.dev>
In-Reply-To: <72738@nixpkgs.nixlore.dev>
References: <72738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72738#discussion_r341872342
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tre/default.nix b/pkgs/tools/system/tre/default.nix
> @@ -0,0 +1,24 @@
> +{ rustPlatform, fetchFromGitHub, stdenv }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "tre-${version}";

```suggestion
  pname = "tre";
```

The name is contrusted of ```${pname}-${version}``` so you should use just the name itself.
