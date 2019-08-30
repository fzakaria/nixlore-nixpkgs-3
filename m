From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Fri, 30 Aug 2019 11:25:24 +0000
Message-ID: <67380.rc319470074@nixpkgs.nixlore.dev>
In-Reply-To: <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r319470074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "uq";
> +  version = "2018-05-27";
> +  name = "${pname}-unstable-${version}"

@doronbehar how did this sneak it? You should have:
```
pname = "uq";
version = "unstable-2018-05-27";
```
No `name`, as it is already implied.
