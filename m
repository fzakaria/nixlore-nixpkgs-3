From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: init at 20170616
Date: Tue, 04 Jul 2017 16:47:50 +0000
Message-ID: <27115.rc125509240@nixpkgs.nixlore.dev>
In-Reply-To: <27115.patch.725cd30a2e44@nixpkgs.nixlore.dev>
References: <27115@nixpkgs.nixlore.dev> <27115.patch.725cd30a2e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27115#discussion_r125509240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +    name = "papirus-icon-theme-${version}";
> +    version = "20170616";
> +
> +    src = fetchFromGitHub {
> +        owner = "PapirusDevelopmentTeam";
> +        repo = "papirus-icon-theme";
> +        rev = "9be3f0f688f33d538f135b590579466946d0bf4c";

variable should be reused here to make updating easier.

```
  rev = "${version}";
```
