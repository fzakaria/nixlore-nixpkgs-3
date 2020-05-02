From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genpass: init at 0.4.1
Date: Sat, 02 May 2020 00:42:07 +0000
Message-ID: <86504.rc418795347@nixpkgs.nixlore.dev>
In-Reply-To: <86504.patch.bd2928af83fb@nixpkgs.nixlore.dev>
References: <86504@nixpkgs.nixlore.dev> <86504.patch.bd2928af83fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86504#discussion_r418795347
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "genpass";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cyplo";
> +    repo = pname;
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
