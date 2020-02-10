From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe: init at 1.5.1
Date: Mon, 10 Feb 2020 19:11:52 +0000
Message-ID: <79325.rc377260852@nixpkgs.nixlore.dev>
In-Reply-To: <79325.patch.dd759b3b67a4@nixpkgs.nixlore.dev>
References: <79325@nixpkgs.nixlore.dev> <79325.patch.dd759b3b67a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79325#discussion_r377260852
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/safe/default.nix b/pkgs/tools/security/safe/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoPackage rec {
> +  pname = "safe";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "starkandwayne";
> +    repo = "safe";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
ofborg failed to download sources.
