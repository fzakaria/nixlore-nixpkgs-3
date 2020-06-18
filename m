From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] the-way: init at 0.3.2
Date: Thu, 18 Jun 2020 15:13:24 +0000
Message-ID: <87710.rc442302788@nixpkgs.nixlore.dev>
In-Reply-To: <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev> <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710#discussion_r442302788
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "the-way";
> +  version = "v0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "out-of-cheese-error";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
